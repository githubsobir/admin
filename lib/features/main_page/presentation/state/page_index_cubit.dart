import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:injectable/injectable.dart';

part 'page_index_state.dart';

@lazySingleton
class PageIndexCubit extends Cubit<PageIndexState> {
  PageIndexCubit() : super(PageIndexState(0));


  void changeIndex(int newIndex) {
    if (newIndex >= 0 && newIndex < 4) {
      emit(PageIndexState(newIndex));
    }
  }
}
