import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'delivrables_details_event.dart';

part 'delivrables_details_state.dart';

class DelivrablesDetailsBloc
    extends Bloc<DelivrablesDetailsEvent, DelivrablesDetailsState> {
  DelivrablesDetailsBloc() : super(DelivrablesDetailsInitial()) {
    on<DelivrablesDetailsEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
