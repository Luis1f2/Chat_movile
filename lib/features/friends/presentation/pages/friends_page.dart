import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../message/presentation/pages/messages_page.dart';
import '../providers/friends_provider.dart';
import '../widgets/friend_card.dart';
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
      if (mounted) {
        context.read<FriendsProvider>().loadContacts();
      }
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contactos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthProvider>().logout();
              context.read<FriendsProvider>().reset();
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
                  if (user.id == currentUser?.id) {
                    return const SizedBox.shrink();
                  }
                  return UserSearchResultCard(
                    user: user,
                    isLoading: provider.isLoading,
                    onAddFriend: () {
                      provider.addContact(user.id);
                    },
                  );
                },
              ),
            )
          else
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => provider.loadContacts(),
                child: provider.contacts.isEmpty && !provider.isLoading
                    ? ListView(
                        children: const [
                          SizedBox(height: 100),
                          Center(child: Text('No tienes contactos aún.')),
                        ],
                      )
                    : ListView.builder(
                        itemCount: provider.contacts.length,
                        itemBuilder: (context, index) {
                          final contact = provider.contacts[index];
                          return FriendCard(
                            contact: contact,
                            isLoading: provider.isLoading,
                            onMessage: () {
                              Navigator.pushNamed(
                                context,
                                MessagesPage.routeName,
                                arguments: contact.userId,
                              );
                            },
                            onDelete: () {
                              provider.deleteContact(contact.id);
                            },
                          );
                        },
                      ),
              ),
            ),
        ],
      ),
    );
  }
}
