<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'dart:convert';
=======
import 'dart:convert' show jsonEncode;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'dart:convert' show jsonEncode;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'dart:convert' show jsonEncode;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

import 'package:PiliPlus/build_config.dart';
import 'package:PiliPlus/common/constants.dart';
import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/sponsor_block_api.dart';
import 'package:PiliPlus/models/common/sponsor_block/post_segment_model.dart';
import 'package:PiliPlus/models/common/sponsor_block/segment_type.dart';
import 'package:PiliPlus/models_new/sponsor_block/segment_item.dart';
import 'package:PiliPlus/models_new/sponsor_block/user_info.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/utils.dart';
=======
import 'package:PiliPlus/utils/accounts/account.dart' show NoAccount;
import 'package:PiliPlus/utils/storage_pref.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/utils/accounts/account.dart' show NoAccount;
import 'package:PiliPlus/utils/storage_pref.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/utils/accounts/account.dart' show NoAccount;
import 'package:PiliPlus/utils/storage_pref.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kDebugMode;

/// https://github.com/hanydd/BilibiliSponsorBlock/wiki/API
abstract final class SponsorBlock {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  static String get blockServer => Pref.blockServer;
  static final options = Options(
    followRedirects: true,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  static String get _blockServer => Pref.blockServer;

  static final _options = Options(
    followRedirects: true,
    extra: const {'account': NoAccount()},
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    // https://github.com/hanydd/BilibiliSponsorBlock/wiki/API#1-%E5%85%AC%E7%94%A8%E5%8F%82%E6%95%B0
    headers: kDebugMode
        ? null
        : {
            'origin': Constants.appName,
            'x-ext-version': BuildConfig.versionName,
          },
    validateStatus: (status) => true,
  );

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  static Error getErrMsg(Response res) {
=======
  static Error _getErrMsg(Response res) {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  static Error _getErrMsg(Response res) {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  static Error _getErrMsg(Response res) {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    String statusMessage = switch (res.statusCode) {
      200 => '意料之外的响应',
      400 => '参数错误',
      403 => '被自动审核机制拒绝',
      404 => '未找到数据',
      409 => '重复提交',
      429 => '提交太快（触发速率控制）',
      500 => '服务器无法获取信息',
      -1 => res.data['message'].toString(), // DioException
      _ => res.statusMessage ?? res.statusCode.toString(),
    };
    if (res.statusCode != null && res.statusCode != -1) {
      final data = res.data;
      if (res.statusCode == 200 ||
          (data is String && data.isNotEmpty && data.length < 200)) {
        statusMessage = '$statusMessage：$data';
      }
    }
    return Error(statusMessage, code: res.statusCode);
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  static String _api(String url) => '$blockServer/api/$url';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  static String _api(String api) => '$_blockServer/api/$api';

  static Future<Response> _get(
    String api, {
    Map<String, dynamic>? queryParameters,
  }) => Request().get(
    _api(api),
    queryParameters: queryParameters,
    options: _options,
  );

  static Future<Response> _post(
    String api, {
    Object? data,
    Map<String, dynamic>? queryParameters,
  }) => Request().post(
    _api(api),
    data: data,
    queryParameters: queryParameters,
    options: _options,
  );
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  static Future<LoadingState<List<SegmentItemModel>>> getSkipSegments({
    required String bvid,
    required int cid,
  }) async {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final res = await Request().get(
      _api(SponsorBlockApi.skipSegments),
      queryParameters: {
        'videoID': bvid,
        'cid': cid,
      },
      options: options,
=======
    final res = await _get(
      SponsorBlockApi.skipSegments,
      queryParameters: {'videoID': bvid, 'cid': cid},
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    final res = await _get(
      SponsorBlockApi.skipSegments,
      queryParameters: {'videoID': bvid, 'cid': cid},
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    final res = await _get(
      SponsorBlockApi.skipSegments,
      queryParameters: {'videoID': bvid, 'cid': cid},
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );

    if (res.statusCode == 200) {
      if (res.data case final List list) {
        return Success(list.map((i) => SegmentItemModel.fromJson(i)).toList());
      }
    }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return getErrMsg(res);
=======
    return _getErrMsg(res);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    return _getErrMsg(res);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    return _getErrMsg(res);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  static Future<LoadingState<void>> voteOnSponsorTime({
    required String uuid,
    int? type,
    SegmentType? category,
  }) async {
    assert((type == null) != (category == null));
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final res = await Request().post(
      _api(SponsorBlockApi.voteOnSponsorTime),
=======
    final res = await _post(
      SponsorBlockApi.voteOnSponsorTime,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    final res = await _post(
      SponsorBlockApi.voteOnSponsorTime,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    final res = await _post(
      SponsorBlockApi.voteOnSponsorTime,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      queryParameters: {
        'UUID': uuid,
        'type': ?type,
        'category': ?category?.name,
        'userID': Pref.blockUserID,
      },
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      options: options,
    );
    return res.statusCode == 200 ? const Success(null) : getErrMsg(res);
  }

  static Future<LoadingState<void>> viewedVideoSponsorTime(String uuid) async {
    final res = await Request().post(
      _api(SponsorBlockApi.viewedVideoSponsorTime),
      data: {'UUID': uuid},
      options: options,
    );
    return res.statusCode == 200 ? const Success(null) : getErrMsg(res);
  }

  static Future<LoadingState<void>> uptimeStatus() async {
    final res = await Request().get(
      _api(SponsorBlockApi.uptimeStatus),
      options: options,
    );
    if (res.statusCode == 200 &&
        res.data is String &&
        Utils.isStringNumeric(res.data)) {
      return const Success(null);
    }
    return getErrMsg(res);
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );
    return res.statusCode == 200 ? const Success(null) : _getErrMsg(res);
  }

  static Future<LoadingState<void>> viewedVideoSponsorTime(String uuid) async {
    final res = await _post(
      SponsorBlockApi.viewedVideoSponsorTime,
      data: {'UUID': uuid},
    );
    return res.statusCode == 200 ? const Success(null) : _getErrMsg(res);
  }

  static Future<LoadingState<void>> ready() async {
    final res = await _get(SponsorBlockApi.ready);
    if (res.statusCode == 200) {
      return const Success(null);
    }
    return _getErrMsg(res);
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  static Future<LoadingState<UserInfo>> userInfo(
    List<String> query, {
    String? userId,
  }) async {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final res = await Request().get(
      _api(SponsorBlockApi.userInfo),
=======
    final res = await _get(
      SponsorBlockApi.userInfo,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    final res = await _get(
      SponsorBlockApi.userInfo,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    final res = await _get(
      SponsorBlockApi.userInfo,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      queryParameters: {
        'userID': userId ?? Pref.blockUserID,
        'values': jsonEncode(query),
      },
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      options: options,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );
    if (res.statusCode == 200) {
      return Success(UserInfo.fromJson(res.data));
    }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return getErrMsg(res);
=======
    return _getErrMsg(res);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    return _getErrMsg(res);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    return _getErrMsg(res);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  static Future<LoadingState<List<SegmentItemModel>>> postSkipSegments({
    required String bvid,
    required int cid,
    required double videoDuration,
    required List<PostSegmentModel> segments,
  }) async {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final res = await Request().post(
      _api(SponsorBlockApi.skipSegments),
=======
    final res = await _post(
      SponsorBlockApi.skipSegments,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    final res = await _post(
      SponsorBlockApi.skipSegments,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    final res = await _post(
      SponsorBlockApi.skipSegments,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      data: {
        'videoID': bvid,
        'cid': cid.toString(),
        'userID': Pref.blockUserID,
        'userAgent': kDebugMode
            ? Constants.userAgent
            : '${Constants.appName}/${BuildConfig.versionName}',
        'videoDuration': videoDuration,
        'segments': segments
            .map(
              (item) => {
                'segment': [item.segment.first, item.segment.second],
                'category': item.category.name,
                'actionType': item.actionType.name,
              },
            )
            .toList(),
      },
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      options: options,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );

    if (res.statusCode == 200) {
      if (res.data case final List list) {
        return Success(list.map((i) => SegmentItemModel.fromJson(i)).toList());
      }
    }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return getErrMsg(res);
=======
    return _getErrMsg(res);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    return _getErrMsg(res);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    return _getErrMsg(res);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  /// {
  ///   "bvID": string,     // B站视频BVID
  ///   "cid": string,      // 视频CID
  ///   "ytbID": string,    // YouTube视频ID
  ///   "UUID": string,     // 绑定记录的UUID（不是视频中片段的UUID，是绑定记录本身的UUID）
  ///   "votes": int,       // 绑定记录的投票数
  ///   "locked": int,      // 绑定记录是否锁定
  /// }
  /// TODO: show port video info dialog
  static Future<LoadingState<String>> getPortVideo({
    required String bvid,
    required int cid,
  }) async {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final res = await Request().get(
      _api(SponsorBlockApi.portVideo),
=======
    final res = await _get(
      SponsorBlockApi.portVideo,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    final res = await _get(
      SponsorBlockApi.portVideo,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    final res = await _get(
      SponsorBlockApi.portVideo,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      queryParameters: {
        'videoID': bvid,
        'cid': cid.toString(),
      },
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      options: options,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );

    if (res.statusCode == 200) {
      if (res.data case final Map<String, dynamic> data) {
        if (data['ytbID'] case String ytbId) {
          return Success(ytbId);
        }
      }
    }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return getErrMsg(res);
=======
    return _getErrMsg(res);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    return _getErrMsg(res);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    return _getErrMsg(res);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  static Future<LoadingState<String>> postPortVideo({
    required String bvid,
    required int cid,
    required String ytbId,
    required int videoDuration,
  }) async {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final res = await Request().post(
      _api(SponsorBlockApi.portVideo),
=======
    final res = await _post(
      SponsorBlockApi.portVideo,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    final res = await _post(
      SponsorBlockApi.portVideo,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    final res = await _post(
      SponsorBlockApi.portVideo,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      data: {
        'bvID': bvid,
        'cid': cid.toString(),
        'ytbID': ytbId,
        'userID': Pref.blockUserID,
        'biliDuration': videoDuration,
      },
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      options: options,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );

    if (res.statusCode == 200) {
      if (res.data case final Map<String, dynamic> data) {
        if (data['UUID'] case String uuid) {
          return Success(uuid);
        }
      }
    }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return getErrMsg(res);
=======
    return _getErrMsg(res);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    return _getErrMsg(res);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    return _getErrMsg(res);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }
}
