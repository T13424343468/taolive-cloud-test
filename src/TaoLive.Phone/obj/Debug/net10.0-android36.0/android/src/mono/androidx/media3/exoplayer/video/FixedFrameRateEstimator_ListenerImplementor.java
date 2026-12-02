package mono.androidx.media3.exoplayer.video;


public class FixedFrameRateEstimator_ListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.exoplayer.video.FixedFrameRateEstimator.Listener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onFrameRateEstimateChanged:(F)V:GetOnFrameRateEstimateChanged_FHandler:AndroidX.Media3.ExoPlayer.Video.FixedFrameRateEstimator+IListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"";
		mono.android.Runtime.register ("AndroidX.Media3.ExoPlayer.Video.FixedFrameRateEstimator+IListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", FixedFrameRateEstimator_ListenerImplementor.class, __md_methods);
	}

	public FixedFrameRateEstimator_ListenerImplementor ()
	{
		super ();
		if (getClass () == FixedFrameRateEstimator_ListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.ExoPlayer.Video.FixedFrameRateEstimator+IListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", "", this, new java.lang.Object[] {  });
		}
	}

	public void onFrameRateEstimateChanged (float p0)
	{
		n_onFrameRateEstimateChanged (p0);
	}

	private native void n_onFrameRateEstimateChanged (float p0);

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
