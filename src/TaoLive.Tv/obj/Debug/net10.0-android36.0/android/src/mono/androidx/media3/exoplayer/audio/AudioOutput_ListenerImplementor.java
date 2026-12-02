package mono.androidx.media3.exoplayer.audio;


public class AudioOutput_ListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.exoplayer.audio.AudioOutput.Listener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onOffloadDataRequest:()V:GetOnOffloadDataRequestHandler:AndroidX.Media3.ExoPlayer.Audio.IAudioOutputListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"n_onOffloadPresentationEnded:()V:GetOnOffloadPresentationEndedHandler:AndroidX.Media3.ExoPlayer.Audio.IAudioOutputListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"n_onPositionAdvancing:(J)V:GetOnPositionAdvancing_JHandler:AndroidX.Media3.ExoPlayer.Audio.IAudioOutputListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"n_onReleased:()V:GetOnReleasedHandler:AndroidX.Media3.ExoPlayer.Audio.IAudioOutputListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"n_onUnderrun:()V:GetOnUnderrunHandler:AndroidX.Media3.ExoPlayer.Audio.IAudioOutputListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"";
		mono.android.Runtime.register ("AndroidX.Media3.ExoPlayer.Audio.IAudioOutputListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", AudioOutput_ListenerImplementor.class, __md_methods);
	}

	public AudioOutput_ListenerImplementor ()
	{
		super ();
		if (getClass () == AudioOutput_ListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.ExoPlayer.Audio.IAudioOutputListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", "", this, new java.lang.Object[] {  });
		}
	}

	public void onOffloadDataRequest ()
	{
		n_onOffloadDataRequest ();
	}

	private native void n_onOffloadDataRequest ();

	public void onOffloadPresentationEnded ()
	{
		n_onOffloadPresentationEnded ();
	}

	private native void n_onOffloadPresentationEnded ();

	public void onPositionAdvancing (long p0)
	{
		n_onPositionAdvancing (p0);
	}

	private native void n_onPositionAdvancing (long p0);

	public void onReleased ()
	{
		n_onReleased ();
	}

	private native void n_onReleased ();

	public void onUnderrun ()
	{
		n_onUnderrun ();
	}

	private native void n_onUnderrun ();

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
