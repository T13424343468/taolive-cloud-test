package mono.androidx.media3.common.video;


public class SurfaceHolderFrameWriter_ListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.common.video.SurfaceHolderFrameWriter.Listener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onEnded:()V:GetOnEndedHandler:AndroidX.Media3.Common.Video.SurfaceHolderFrameWriter+IListenerInvoker, Xamarin.AndroidX.Media3.Common\n" +
			"n_onError:(Landroidx/media3/common/VideoFrameProcessingException;)V:GetOnError_Landroidx_media3_common_VideoFrameProcessingException_Handler:AndroidX.Media3.Common.Video.SurfaceHolderFrameWriter+IListenerInvoker, Xamarin.AndroidX.Media3.Common\n" +
			"n_onFrameAboutToBeRendered:(JJLandroidx/media3/common/Format;)V:GetOnFrameAboutToBeRendered_JJLandroidx_media3_common_Format_Handler:AndroidX.Media3.Common.Video.SurfaceHolderFrameWriter+IListenerInvoker, Xamarin.AndroidX.Media3.Common\n" +
			"";
		mono.android.Runtime.register ("AndroidX.Media3.Common.Video.SurfaceHolderFrameWriter+IListenerImplementor, Xamarin.AndroidX.Media3.Common", SurfaceHolderFrameWriter_ListenerImplementor.class, __md_methods);
	}

	public SurfaceHolderFrameWriter_ListenerImplementor ()
	{
		super ();
		if (getClass () == SurfaceHolderFrameWriter_ListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.Common.Video.SurfaceHolderFrameWriter+IListenerImplementor, Xamarin.AndroidX.Media3.Common", "", this, new java.lang.Object[] {  });
		}
	}

	public void onEnded ()
	{
		n_onEnded ();
	}

	private native void n_onEnded ();

	public void onError (androidx.media3.common.VideoFrameProcessingException p0)
	{
		n_onError (p0);
	}

	private native void n_onError (androidx.media3.common.VideoFrameProcessingException p0);

	public void onFrameAboutToBeRendered (long p0, long p1, androidx.media3.common.Format p2)
	{
		n_onFrameAboutToBeRendered (p0, p1, p2);
	}

	private native void n_onFrameAboutToBeRendered (long p0, long p1, androidx.media3.common.Format p2);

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
