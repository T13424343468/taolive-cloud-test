package crc64928605a5ef146bd8;


public class ExoPlayerKernel_SegmentLoadForwarder
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.exoplayer.analytics.AnalyticsListener
{

	public ExoPlayerKernel_SegmentLoadForwarder ()
	{
		super ();
		if (getClass () == ExoPlayerKernel_SegmentLoadForwarder.class) {
			mono.android.TypeManager.Activate ("TaoLive.Kernel.Android.ExoPlayerKernel+SegmentLoadForwarder, TaoLive.Kernel.Android", "", this, new java.lang.Object[] {  });
		}
	}

	public void onAudioAttributesChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.AudioAttributes p1)
	{
		n_onAudioAttributesChanged (p0, p1);
	}

	private native void n_onAudioAttributesChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.AudioAttributes p1);

	public void onAudioCodecError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.Exception p1)
	{
		n_onAudioCodecError (p0, p1);
	}

	private native void n_onAudioCodecError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.Exception p1);

	public void onAudioDecoderInitialized (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1, long p2)
	{
		n_onAudioDecoderInitialized (p0, p1, p2);
	}

	private native void n_onAudioDecoderInitialized (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1, long p2);

	public void onAudioDecoderInitialized (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1, long p2, long p3)
	{
		n_onAudioDecoderInitialized (p0, p1, p2, p3);
	}

	private native void n_onAudioDecoderInitialized (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1, long p2, long p3);

	public void onAudioDecoderReleased (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1)
	{
		n_onAudioDecoderReleased (p0, p1);
	}

	private native void n_onAudioDecoderReleased (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1);

	public void onAudioDisabled (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.DecoderCounters p1)
	{
		n_onAudioDisabled (p0, p1);
	}

	private native void n_onAudioDisabled (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.DecoderCounters p1);

	public void onAudioEnabled (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.DecoderCounters p1)
	{
		n_onAudioEnabled (p0, p1);
	}

	private native void n_onAudioEnabled (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.DecoderCounters p1);

	public void onAudioInputFormatChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Format p1, androidx.media3.exoplayer.DecoderReuseEvaluation p2)
	{
		n_onAudioInputFormatChanged (p0, p1, p2);
	}

	private native void n_onAudioInputFormatChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Format p1, androidx.media3.exoplayer.DecoderReuseEvaluation p2);

	public void onAudioPositionAdvancing (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, long p1)
	{
		n_onAudioPositionAdvancing (p0, p1);
	}

	private native void n_onAudioPositionAdvancing (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, long p1);

	public void onAudioSessionIdChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1)
	{
		n_onAudioSessionIdChanged (p0, p1);
	}

	private native void n_onAudioSessionIdChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1);

	public void onAudioSinkError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.Exception p1)
	{
		n_onAudioSinkError (p0, p1);
	}

	private native void n_onAudioSinkError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.Exception p1);

	public void onAudioTrackInitialized (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.audio.AudioSink.AudioTrackConfig p1)
	{
		n_onAudioTrackInitialized (p0, p1);
	}

	private native void n_onAudioTrackInitialized (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.audio.AudioSink.AudioTrackConfig p1);

	public void onAudioTrackReleased (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.audio.AudioSink.AudioTrackConfig p1)
	{
		n_onAudioTrackReleased (p0, p1);
	}

	private native void n_onAudioTrackReleased (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.audio.AudioSink.AudioTrackConfig p1);

	public void onAudioUnderrun (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, long p2, long p3)
	{
		n_onAudioUnderrun (p0, p1, p2, p3);
	}

	private native void n_onAudioUnderrun (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, long p2, long p3);

	public void onAvailableCommandsChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Player.Commands p1)
	{
		n_onAvailableCommandsChanged (p0, p1);
	}

	private native void n_onAvailableCommandsChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Player.Commands p1);

	public void onBandwidthEstimate (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, long p2, long p3)
	{
		n_onBandwidthEstimate (p0, p1, p2, p3);
	}

	private native void n_onBandwidthEstimate (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, long p2, long p3);

	public void onCues (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.text.CueGroup p1)
	{
		n_onCues (p0, p1);
	}

	private native void n_onCues (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.text.CueGroup p1);

	public void onCues (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.util.List p1)
	{
		n_onCues (p0, p1);
	}

	private native void n_onCues (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.util.List p1);

	public void onDeviceInfoChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.DeviceInfo p1)
	{
		n_onDeviceInfoChanged (p0, p1);
	}

	private native void n_onDeviceInfoChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.DeviceInfo p1);

	public void onDeviceVolumeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, boolean p2)
	{
		n_onDeviceVolumeChanged (p0, p1, p2);
	}

	private native void n_onDeviceVolumeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, boolean p2);

	public void onDownstreamFormatChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.MediaLoadData p1)
	{
		n_onDownstreamFormatChanged (p0, p1);
	}

	private native void n_onDownstreamFormatChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.MediaLoadData p1);

	public void onDrmKeysLoaded (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0)
	{
		n_onDrmKeysLoaded (p0);
	}

	private native void n_onDrmKeysLoaded (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0);

	public void onDrmKeysLoaded (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.drm.KeyRequestInfo p1)
	{
		n_onDrmKeysLoaded (p0, p1);
	}

	private native void n_onDrmKeysLoaded (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.drm.KeyRequestInfo p1);

	public void onDrmKeysRemoved (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0)
	{
		n_onDrmKeysRemoved (p0);
	}

	private native void n_onDrmKeysRemoved (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0);

	public void onDrmKeysRestored (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0)
	{
		n_onDrmKeysRestored (p0);
	}

	private native void n_onDrmKeysRestored (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0);

	public void onDrmSessionAcquired (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0)
	{
		n_onDrmSessionAcquired (p0);
	}

	private native void n_onDrmSessionAcquired (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0);

	public void onDrmSessionAcquired (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1)
	{
		n_onDrmSessionAcquired (p0, p1);
	}

	private native void n_onDrmSessionAcquired (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1);

	public void onDrmSessionManagerError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.Exception p1)
	{
		n_onDrmSessionManagerError (p0, p1);
	}

	private native void n_onDrmSessionManagerError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.Exception p1);

	public void onDrmSessionReleased (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0)
	{
		n_onDrmSessionReleased (p0);
	}

	private native void n_onDrmSessionReleased (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0);

	public void onDroppedSeeksWhileScrubbing (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1)
	{
		n_onDroppedSeeksWhileScrubbing (p0, p1);
	}

	private native void n_onDroppedSeeksWhileScrubbing (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1);

	public void onDroppedVideoFrames (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, long p2)
	{
		n_onDroppedVideoFrames (p0, p1, p2);
	}

	private native void n_onDroppedVideoFrames (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, long p2);

	public void onEvents (androidx.media3.common.Player p0, androidx.media3.exoplayer.analytics.AnalyticsListener.Events p1)
	{
		n_onEvents (p0, p1);
	}

	private native void n_onEvents (androidx.media3.common.Player p0, androidx.media3.exoplayer.analytics.AnalyticsListener.Events p1);

	public void onIsLoadingChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1)
	{
		n_onIsLoadingChanged (p0, p1);
	}

	private native void n_onIsLoadingChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1);

	public void onIsPlayingChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1)
	{
		n_onIsPlayingChanged (p0, p1);
	}

	private native void n_onIsPlayingChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1);

	public void onLoadCanceled (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.LoadEventInfo p1, androidx.media3.exoplayer.source.MediaLoadData p2)
	{
		n_onLoadCanceled (p0, p1, p2);
	}

	private native void n_onLoadCanceled (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.LoadEventInfo p1, androidx.media3.exoplayer.source.MediaLoadData p2);

	public void onLoadCompleted (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.LoadEventInfo p1, androidx.media3.exoplayer.source.MediaLoadData p2)
	{
		n_onLoadCompleted (p0, p1, p2);
	}

	private native void n_onLoadCompleted (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.LoadEventInfo p1, androidx.media3.exoplayer.source.MediaLoadData p2);

	public void onLoadError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.LoadEventInfo p1, androidx.media3.exoplayer.source.MediaLoadData p2, java.io.IOException p3, boolean p4)
	{
		n_onLoadError (p0, p1, p2, p3, p4);
	}

	private native void n_onLoadError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.LoadEventInfo p1, androidx.media3.exoplayer.source.MediaLoadData p2, java.io.IOException p3, boolean p4);

	public void onLoadStarted (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.LoadEventInfo p1, androidx.media3.exoplayer.source.MediaLoadData p2, int p3)
	{
		n_onLoadStarted (p0, p1, p2, p3);
	}

	private native void n_onLoadStarted (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.LoadEventInfo p1, androidx.media3.exoplayer.source.MediaLoadData p2, int p3);

	public void onLoadingChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1)
	{
		n_onLoadingChanged (p0, p1);
	}

	private native void n_onLoadingChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1);

	public void onMaxSeekToPreviousPositionChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, long p1)
	{
		n_onMaxSeekToPreviousPositionChanged (p0, p1);
	}

	private native void n_onMaxSeekToPreviousPositionChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, long p1);

	public void onMediaItemTransition (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.MediaItem p1, int p2)
	{
		n_onMediaItemTransition (p0, p1, p2);
	}

	private native void n_onMediaItemTransition (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.MediaItem p1, int p2);

	public void onMediaMetadataChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.MediaMetadata p1)
	{
		n_onMediaMetadataChanged (p0, p1);
	}

	private native void n_onMediaMetadataChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.MediaMetadata p1);

	public void onMetadata (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Metadata p1)
	{
		n_onMetadata (p0, p1);
	}

	private native void n_onMetadata (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Metadata p1);

	public void onPlayWhenReadyChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1, int p2)
	{
		n_onPlayWhenReadyChanged (p0, p1, p2);
	}

	private native void n_onPlayWhenReadyChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1, int p2);

	public void onPlaybackParametersChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.PlaybackParameters p1)
	{
		n_onPlaybackParametersChanged (p0, p1);
	}

	private native void n_onPlaybackParametersChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.PlaybackParameters p1);

	public void onPlaybackStateChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1)
	{
		n_onPlaybackStateChanged (p0, p1);
	}

	private native void n_onPlaybackStateChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1);

	public void onPlaybackSuppressionReasonChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1)
	{
		n_onPlaybackSuppressionReasonChanged (p0, p1);
	}

	private native void n_onPlaybackSuppressionReasonChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1);

	public void onPlayerError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.PlaybackException p1)
	{
		n_onPlayerError (p0, p1);
	}

	private native void n_onPlayerError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.PlaybackException p1);

	public void onPlayerErrorChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.PlaybackException p1)
	{
		n_onPlayerErrorChanged (p0, p1);
	}

	private native void n_onPlayerErrorChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.PlaybackException p1);

	public void onPlayerReleased (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0)
	{
		n_onPlayerReleased (p0);
	}

	private native void n_onPlayerReleased (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0);

	public void onPlayerStateChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1, int p2)
	{
		n_onPlayerStateChanged (p0, p1, p2);
	}

	private native void n_onPlayerStateChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1, int p2);

	public void onPlaylistMetadataChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.MediaMetadata p1)
	{
		n_onPlaylistMetadataChanged (p0, p1);
	}

	private native void n_onPlaylistMetadataChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.MediaMetadata p1);

	public void onPositionDiscontinuity (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Player.PositionInfo p1, androidx.media3.common.Player.PositionInfo p2, int p3)
	{
		n_onPositionDiscontinuity (p0, p1, p2, p3);
	}

	private native void n_onPositionDiscontinuity (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Player.PositionInfo p1, androidx.media3.common.Player.PositionInfo p2, int p3);

	public void onPositionDiscontinuity (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1)
	{
		n_onPositionDiscontinuity (p0, p1);
	}

	private native void n_onPositionDiscontinuity (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1);

	public void onRenderedFirstFrame (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.Object p1, long p2)
	{
		n_onRenderedFirstFrame (p0, p1, p2);
	}

	private native void n_onRenderedFirstFrame (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.Object p1, long p2);

	public void onRendererReadyChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, int p2, boolean p3)
	{
		n_onRendererReadyChanged (p0, p1, p2, p3);
	}

	private native void n_onRendererReadyChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, int p2, boolean p3);

	public void onRepeatModeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1)
	{
		n_onRepeatModeChanged (p0, p1);
	}

	private native void n_onRepeatModeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1);

	public void onSeekBackIncrementChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, long p1)
	{
		n_onSeekBackIncrementChanged (p0, p1);
	}

	private native void n_onSeekBackIncrementChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, long p1);

	public void onSeekForwardIncrementChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, long p1)
	{
		n_onSeekForwardIncrementChanged (p0, p1);
	}

	private native void n_onSeekForwardIncrementChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, long p1);

	public void onSeekStarted (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0)
	{
		n_onSeekStarted (p0);
	}

	private native void n_onSeekStarted (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0);

	public void onShuffleModeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1)
	{
		n_onShuffleModeChanged (p0, p1);
	}

	private native void n_onShuffleModeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1);

	public void onSkipSilenceEnabledChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1)
	{
		n_onSkipSilenceEnabledChanged (p0, p1);
	}

	private native void n_onSkipSilenceEnabledChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, boolean p1);

	public void onSurfaceSizeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, int p2)
	{
		n_onSurfaceSizeChanged (p0, p1, p2);
	}

	private native void n_onSurfaceSizeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, int p2);

	public void onTimelineChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1)
	{
		n_onTimelineChanged (p0, p1);
	}

	private native void n_onTimelineChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1);

	public void onTrackSelectionParametersChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.TrackSelectionParameters p1)
	{
		n_onTrackSelectionParametersChanged (p0, p1);
	}

	private native void n_onTrackSelectionParametersChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.TrackSelectionParameters p1);

	public void onTracksChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Tracks p1)
	{
		n_onTracksChanged (p0, p1);
	}

	private native void n_onTracksChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Tracks p1);

	public void onUpstreamDiscarded (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.MediaLoadData p1)
	{
		n_onUpstreamDiscarded (p0, p1);
	}

	private native void n_onUpstreamDiscarded (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.source.MediaLoadData p1);

	public void onVideoCodecError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.Exception p1)
	{
		n_onVideoCodecError (p0, p1);
	}

	private native void n_onVideoCodecError (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.Exception p1);

	public void onVideoDecoderInitialized (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1, long p2)
	{
		n_onVideoDecoderInitialized (p0, p1, p2);
	}

	private native void n_onVideoDecoderInitialized (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1, long p2);

	public void onVideoDecoderInitialized (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1, long p2, long p3)
	{
		n_onVideoDecoderInitialized (p0, p1, p2, p3);
	}

	private native void n_onVideoDecoderInitialized (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1, long p2, long p3);

	public void onVideoDecoderReleased (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1)
	{
		n_onVideoDecoderReleased (p0, p1);
	}

	private native void n_onVideoDecoderReleased (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, java.lang.String p1);

	public void onVideoDisabled (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.DecoderCounters p1)
	{
		n_onVideoDisabled (p0, p1);
	}

	private native void n_onVideoDisabled (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.DecoderCounters p1);

	public void onVideoEnabled (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.DecoderCounters p1)
	{
		n_onVideoEnabled (p0, p1);
	}

	private native void n_onVideoEnabled (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.exoplayer.DecoderCounters p1);

	public void onVideoFrameProcessingOffset (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, long p1, int p2)
	{
		n_onVideoFrameProcessingOffset (p0, p1, p2);
	}

	private native void n_onVideoFrameProcessingOffset (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, long p1, int p2);

	public void onVideoInputFormatChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Format p1, androidx.media3.exoplayer.DecoderReuseEvaluation p2)
	{
		n_onVideoInputFormatChanged (p0, p1, p2);
	}

	private native void n_onVideoInputFormatChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.Format p1, androidx.media3.exoplayer.DecoderReuseEvaluation p2);

	public void onVideoSizeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.VideoSize p1)
	{
		n_onVideoSizeChanged (p0, p1);
	}

	private native void n_onVideoSizeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, androidx.media3.common.VideoSize p1);

	public void onVideoSizeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, int p2, int p3, float p4)
	{
		n_onVideoSizeChanged (p0, p1, p2, p3, p4);
	}

	private native void n_onVideoSizeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, int p1, int p2, int p3, float p4);

	public void onVolumeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, float p1)
	{
		n_onVolumeChanged (p0, p1);
	}

	private native void n_onVolumeChanged (androidx.media3.exoplayer.analytics.AnalyticsListener.EventTime p0, float p1);

	private java.util.ArrayList refList;
	public void monodroidAddReference (java.lang.Object obj)
	{
		if (refList == null)
			refList = new java.util.ArrayList ();
		refList.add (obj);
	}

	public void monodroidClearReferences ()
	{
		if (refList != null)
			refList.clear ();
	}
}
