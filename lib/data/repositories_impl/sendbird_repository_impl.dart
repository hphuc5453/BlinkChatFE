import 'package:blink_chat/data/data_sources/sendbird_data_source.dart';
import 'package:blink_chat/domain/repositories/sendbird_repository.dart';

class SendbirdRepositoryImpl implements SendbirdRepository {

  SendbirdDataSource sendbirdDataSource;

  SendbirdRepositoryImpl(this.sendbirdDataSource);

  @override
  Future<void> connect(String userId) async {
    await sendbirdDataSource.connect(userId);
  }
}