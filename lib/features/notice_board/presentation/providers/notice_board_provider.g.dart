// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_board_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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

String _$noticeRepositoryHash() => r'663a9340d942cd13d7c1cd2fd2219044acb8c611';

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

String _$noticeBoardHash() => r'0b49a03c1a8f27163295a60e92699e650748aeab';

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
