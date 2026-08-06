import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../message/presentation/pages/messages_page.dart';
import '../providers/friends_provider.dart';
import '../widgets/friend_card.dart';
import '../widgets/friend_request_card.dart';
import '../widgets/user_search_result_card.dart';

class FriendsPage extends StatefulWidget {
  static const String routeName = '/friends';

  const FriendsPage({super.key});

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage> {
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = context.read<FriendsProvider>();
      provider.loadFriends();
      provider.loadRequests();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _onSearch() {
    final query = searchController.text.trim();
    if (query.isNotEmpty) {
      context.read<FriendsProvider>().searchUsers(query);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FriendsProvider>();
    final currentUser = context.read<AuthProvider>().user;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Amigos'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Mis Amigos'),
              Tab(text: 'Solicitudes'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                // Sencillo logout: volver al login
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SearchBar(
                controller: searchController,
                hintText: 'Buscar usuarios...',
                trailing: [
                  IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: provider.isSearching ? null : _onSearch,
                  ),
                  if (provider.searchResults.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        searchController.clear();
                        provider.clearSearch();
                      },
                    ),
                ],
                onSubmitted: (_) => _onSearch(),
              ),
            ),

            if (provider.errorMessage != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  provider.errorMessage!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),

            if (provider.successMessage != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  provider.successMessage!,
                  style: const TextStyle(color: Colors.green),
                ),
              ),

            if (provider.isSearching) const LinearProgressIndicator(),

            if (provider.searchResults.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: provider.searchResults.length,
                  itemBuilder: (context, index) {
                    final user = provider.searchResults[index];
                    // No mostrar al propio usuario en la búsqueda
                    if (user.id == currentUser?.id) {
                      return const SizedBox.shrink();
                    }
                    return UserSearchResultCard(
                      user: user,
                      isLoading: provider.isLoading,
                      onAddFriend: () {
                        provider.sendRequest(user.id);
                      },
                    );
                  },
                ),
              )
            else
              Expanded(
                child: TabBarView(
                  children: [
                    // Tab 1: Amigos
                    RefreshIndicator(
                      onRefresh: () => provider.loadFriends(),
                      child: provider.friends.isEmpty && !provider.isLoading
                          ? const Center(child: Text('No tienes amigos aún.'))
                          : ListView.builder(
                              itemCount: provider.friends.length,
                              itemBuilder: (context, index) {
                                final friendship = provider.friends[index];
                                return FriendCard(
                                  friendship: friendship,
                                  isLoading: provider.isLoading,
                                  onMessage: () {
                                    final friendId =
                                        friendship.senderId == currentUser?.id
                                        ? friendship.receiverId
                                        : friendship.senderId;

                                    Navigator.pushNamed(
                                      context,
                                      MessagesPage.routeName,
                                      arguments: friendId,
                                    );
                                  },
                                  onDelete: () {
                                    provider.deleteFriendship(friendship.id);
                                  },
                                );
                              },
                            ),
                    ),
                    // Tab 2: Solicitudes
                    RefreshIndicator(
                      onRefresh: () => provider.loadRequests(),
                      child: provider.requests.isEmpty && !provider.isLoading
                          ? const Center(
                              child: Text('No tienes solicitudes pendientes.'),
                            )
                          : ListView.builder(
                              itemCount: provider.requests.length,
                              itemBuilder: (context, index) {
                                final request = provider.requests[index];
                                return FriendRequestCard(
                                  request: request,
                                  isLoading: provider.isLoading,
                                  onAccept: () {
                                    provider.acceptRequest(request.id);
                                  },
                                  onReject: () {
                                    provider.deleteFriendship(request.id);
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
