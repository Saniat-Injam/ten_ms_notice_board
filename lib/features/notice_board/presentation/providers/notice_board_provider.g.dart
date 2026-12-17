// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_board_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticeMockAdapter)
final noticeMockAdapterProvider = NoticeMockAdapterProvider._();

final class NoticeMockAdapterProvider
    extends
        $FunctionalProvider<
          NoticeMockAdapter,
          NoticeMockAdapter,
          NoticeMockAdapter
        >
    with $Provider<NoticeMockAdapter> {
  NoticeMockAdapterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeMockAdapterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeMockAdapterHash();

  @$internal
  @override
  $ProviderElement<NoticeMockAdapter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeMockAdapter create(Ref ref) {
    return noticeMockAdapter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeMockAdapter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeMockAdapter>(value),
    );
  }
}

String _$noticeMockAdapterHash() => r'145d853e0f0d2d4f95b22b1ae6aa4dbe5cd92578';

@ProviderFor(noticeNetworkCaller)
final noticeNetworkCallerProvider = NoticeNetworkCallerProvider._();

final class NoticeNetworkCallerProvider
    extends $FunctionalProvider<NetworkCaller, NetworkCaller, NetworkCaller>
    with $Provider<NetworkCaller> {
  NoticeNetworkCallerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeNetworkCallerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeNetworkCallerHash();

  @$internal
  @override
  $ProviderElement<NetworkCaller> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NetworkCaller create(Ref ref) {
    return noticeNetworkCaller(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetworkCaller value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetworkCaller>(value),
    );
  }
}

String _$noticeNetworkCallerHash() =>
    r'bd42dddc3644ba34bcbebf1a88435dedfedf8c3c';

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'8a2d30965c01d082bdff0e3844373efd231fef2f';

@ProviderFor(NoticeBoard)
final noticeBoardProvider = NoticeBoardProvider._();

final class NoticeBoardProvider
    extends $NotifierProvider<NoticeBoard, NoticeBoardState> {
  NoticeBoardProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeBoardProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardHash();

  @$internal
  @override
  NoticeBoard create() => NoticeBoard();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeBoardState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeBoardState>(value),
    );
  }
}

String _$noticeBoardHash() => r'93392f6ddfe67e72b5dc6e50892056f34a39489d';

abstract class _$NoticeBoard extends $Notifier<NoticeBoardState> {
  NoticeBoardState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeBoardState, NoticeBoardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeBoardState, NoticeBoardState>,
              NoticeBoardState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
