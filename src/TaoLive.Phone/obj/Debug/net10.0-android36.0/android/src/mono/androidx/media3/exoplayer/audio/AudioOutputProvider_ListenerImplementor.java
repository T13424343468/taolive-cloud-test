package mono.androidx.media3.exoplayer.audio;


public class AudioOutputProvider_ListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.exoplayer.audio.AudioOutputProvider.Listener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onFormatSupportChanged:()V:GetOnFormatSupportChangedHandler:AndroidX.Media3.ExoPlayer.Audio.IAudioOutputProviderListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"";
		mono.android.Runtime.register ("AndroidX.Media3.ExoPlayer.Audio.IAudioOutputProviderListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", AudioOutputProvider_ListenerImplementor.class, __md_methods);
	}

	public AudioOutputProvider_ListenerImplementor ()
	{
		super ();
		if (getClass () == AudioOutputProvider_ListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.ExoPlayer.Audio.IAudioOutputProviderListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", "", this, new java.lang.Object[] {  });
		}
	}

	public void onFormatSupportChanged ()
	{
		n_onFormatSupportChanged ();
	}

	private native void n_onFormatSupportChanged ();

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
