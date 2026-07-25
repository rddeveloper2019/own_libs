import 'package:altay/services/http/http_client.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

import 'package:altay/models/cash_orders/cash_order.dart';
import 'dto/cash_orders_dto.dart';

part 'cash_orders_api.g.dart';

@RestApi()
abstract class CashOrdersHttpProvider {
  factory CashOrdersHttpProvider() {
    return _CashOrdersHttpProvider(AppHttpClient());
  }

  /// GET /orders?type=CASH_ORDER - Получение списка заявок на выдачу наличных
  ///
  /// https://wiki.softlab.ru/pages/viewpage.action?pageId=47875553
  ///

  @GET('/orders')
  Future<CashOrdersDto> getCashOrders({
    @Query('clientId') required int clientId,
    @Query('type') List<String> type = const ['CASH_ORDER'],
    @Queries() Map<String, dynamic>? filter,
  });

  /// GET orders/133479?clientId=128169 - Получение подробной информации о заявке на выдачу наличных
  ///
  /// https://wiki.softlab.ru/pages/viewpage.action?pageId=47875555
  ///
  @GET('/orders/{id}')
  Future<CashOrder> getCashOrder({
    @Path('id') required int id,
    @Query('clientId') required int clientId,
  });

  /// DELETE orders/cash/133559?clientId=128169 -  Удаление заявки на выдачу наличных
  ///
  /// https://wiki.softlab.ru/pages/viewpage.action?pageId=47875555
  ///
  @DELETE('/orders/cash/{id}')
  Future<void> deleteOrder({
    @Path('id') required String id,
    @Query('clientId') required int clientId,
  });

  /// POST orders/cash/ -  Создание/сохранение заявки на выдачу наличных
  ///
  /// https://wiki.softlab.ru/pages/viewpage.action?pageId=47875544
  ///
  @POST('/orders/cash')
  Future<CashOrderCreationResponseDto> createOrder({
    @Body() required CashOrderFormDto body,
  });

  /// PUT orders/cash/133559?clientId=128169 -  Редактирование заявки на выдачу наличных
  ///
  /// https://wiki.softlab.ru/pages/viewpage.action?pageId=47875547
  ///
  @PUT('/orders/cash/{id}')
  Future<CashOrderCreationResponseDto> updateOrder({
    @Path('id') required String id,
    @Body() required CashOrderFormDto body,
  });
}
