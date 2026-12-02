package mono.androidx.media3.common.video;


public class FrameProcessor_ListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.common.video.FrameProcessor.Listener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onError:(Landroidx/media3/common/VideoFrameProcessingException;)V:GetOnError_Landroidx_media3_common_VideoFrameProcessingException_Handler:AndroidX.Media3.Common.Video.IFrameProcessorListenerInvoker, Xamarin.AndroidX.Media3.Common\n" +
			"n_onFrameProcessed:(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V:GetOnFrameProcessed_Landroidx_media3_common_video_Frame_Landroidx_media3_common_video_SyncFenceWrapper_Handler:AndroidX.Media3.Common.Video.IFrameProcessorListenerInvoker, Xamarin.AndroidX.Media3.Common\n" +
			"n_onWakeup:()V:GetOnWakeupHandler:AndroidX.Media3.Common.Video.IFrameProcessorListenerInvoker, Xamarin.AndroidX.Media3.Common\n" +
			"";
		mono.android.Runtime.register ("AndroidX.Media3.Common.Video.IFrameProcessorListenerImplementor, Xamarin.AndroidX.Media3.Common", FrameProcessor_ListenerImplementor.class, __md_methods);
	}

	public FrameProcessor_ListenerImplementor ()
	{
		super ();
		if (getClass () == FrameProcessor_ListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.Common.Video.IFrameProcessorListenerImplementor, Xamarin.AndroidX.Media3.Common", "", this, new java.lang.Object[] {  });
		}
	}

	public void onError (androidx.media3.common.VideoFrameProcessingException p0)
	{
		n_onError (p0);
	}

	private native void n_onError (androidx.media3.common.VideoFrameProcessingException p0);

	public void onFrameProcessed (androidx.media3.common.video.Frame p0, androidx.media3.common.video.SyncFenceWrapper p1)
	{
		n_onFrameProcessed (p0, p1);
	}

	private native void n_onFrameProcessed (androidx.media3.common.video.Frame p0, androidx.media3.common.video.SyncFenceWrapper p1);

	public void onWakeup ()
	{
		n_onWakeup ();
	}

	private native void n_onWakeup ();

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
