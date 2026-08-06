import 'package:http/http.dart' as http;

import 'core/http_client.dart';

import 'features/auth/data/datasources/remote/auth_remote_datasource.dart';
import 'features/auth/data/repositories_impl/auth_repository_impl.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/presentation/providers/auth_provider.dart';

import 'features/message/data/datasources/remote/message_remote_datasource.dart';
import 'features/message/data/respositories_impl/message_repository_impl.dart';
import 'features/message/domain/usecase/create_message_usecase.dart';
import 'features/message/domain/usecase/get_message_by_id_usecase.dart';
import 'features/message/domain/usecase/get_messages_usecase.dart';
import 'features/message/presentation/providers/message_provider.dart';

import 'features/friends/data/datasources/remote/friends_remote_datasource.dart';
import 'features/friends/data/repositories_impl/friends_repository_impl.dart';
import 'features/friends/domain/usecases/accept_friend_request_usecase.dart';
import 'features/friends/domain/usecases/delete_friendship_usecase.dart';
import 'features/friends/domain/usecases/get_friend_requests_usecase.dart';
import 'features/friends/domain/usecases/get_friends_usecase.dart';
import 'features/friends/domain/usecases/search_users_usecase.dart';
import 'features/friends/domain/usecases/send_friend_request_usecase.dart';
import 'features/friends/presentation/providers/friends_provider.dart';

class InjectionContainer {
  late final HttpClient httpClient;

  // Auth
  late final AuthRemoteDataSource authRemoteDataSource;
  late final AuthRepositoryImpl authRepositoryImpl;

  late final LoginUseCase loginUseCase;
  late final RegisterUseCase registerUseCase;

  late final AuthProvider authProvider;

  // Message
  late final MessageRemoteDataSource messageRemoteDataSource;
  late final MessageRepositoryImpl messageRepositoryImpl;

  late final CreateMessageUseCase createMessageUseCase;
  late final GetMessageByIdUseCase getMessageByIdUseCase;
  late final GetMessagesUseCase getMessagesUseCase;

  late final MessageProvider messageProvider;

  // Friends
  late final FriendsRemoteDataSource friendsRemoteDataSource;
  late final FriendsRepositoryImpl friendsRepositoryImpl;

  late final SearchUsersUseCase searchUsersUseCase;
  late final GetFriendsUseCase getFriendsUseCase;
  late final GetFriendRequestsUseCase getFriendRequestsUseCase;
  late final SendFriendRequestUseCase sendFriendRequestUseCase;
  late final AcceptFriendRequestUseCase acceptFriendRequestUseCase;
  late final DeleteFriendshipUseCase deleteFriendshipUseCase;

  late final FriendsProvider friendsProvider;

  InjectionContainer() {
    httpClient = HttpClient(http.Client());

    // Auth
    authRemoteDataSource = AuthRemoteDataSource(httpClient);
    authRepositoryImpl = AuthRepositoryImpl(authRemoteDataSource);

    loginUseCase = LoginUseCase(authRepositoryImpl);
    registerUseCase = RegisterUseCase(authRepositoryImpl);

    authProvider = AuthProvider(
      loginUseCase: loginUseCase,
      registerUseCase: registerUseCase,
    );

    // Message
    messageRemoteDataSource = MessageRemoteDataSource(httpClient);
    messageRepositoryImpl = MessageRepositoryImpl(messageRemoteDataSource);

    createMessageUseCase = CreateMessageUseCase(messageRepositoryImpl);
    getMessageByIdUseCase = GetMessageByIdUseCase(messageRepositoryImpl);
    getMessagesUseCase = GetMessagesUseCase(messageRepositoryImpl);

    messageProvider = MessageProvider(
      createMessageUseCase: createMessageUseCase,
      getMessageByIdUseCase: getMessageByIdUseCase,
      getMessagesUseCase: getMessagesUseCase,
    );

    // Friends
    friendsRemoteDataSource = FriendsRemoteDataSource(httpClient);
    friendsRepositoryImpl = FriendsRepositoryImpl(friendsRemoteDataSource);

    searchUsersUseCase = SearchUsersUseCase(friendsRepositoryImpl);
    getFriendsUseCase = GetFriendsUseCase(friendsRepositoryImpl);
    getFriendRequestsUseCase = GetFriendRequestsUseCase(friendsRepositoryImpl);
    sendFriendRequestUseCase = SendFriendRequestUseCase(friendsRepositoryImpl);
    acceptFriendRequestUseCase = AcceptFriendRequestUseCase(
      friendsRepositoryImpl,
    );
    deleteFriendshipUseCase = DeleteFriendshipUseCase(friendsRepositoryImpl);

    friendsProvider = FriendsProvider(
      searchUsersUseCase: searchUsersUseCase,
      getFriendsUseCase: getFriendsUseCase,
      getFriendRequestsUseCase: getFriendRequestsUseCase,
      sendFriendRequestUseCase: sendFriendRequestUseCase,
      acceptFriendRequestUseCase: acceptFriendRequestUseCase,
      deleteFriendshipUseCase: deleteFriendshipUseCase,
    );
  }
}
