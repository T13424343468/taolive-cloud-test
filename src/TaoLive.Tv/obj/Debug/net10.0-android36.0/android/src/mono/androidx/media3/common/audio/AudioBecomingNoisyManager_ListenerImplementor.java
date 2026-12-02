package mono.androidx.media3.common.audio;


public class AudioBecomingNoisyManager_ListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.common.audio.AudioBecomingNoisyManager.Listener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onAudioBecomingNoisy:()V:GetOnAudioBecomingNoisyHandler:AndroidX.Media3.Common.Audio.AudioBecomingNoisyManager+IListenerInvoker, Xamarin.AndroidX.Media3.Common\n" +
			"";
		mono.android.Runtime.register ("AndroidX.Media3.Common.Audio.AudioBecomingNoisyManager+IListenerImplementor, Xamarin.AndroidX.Media3.Common", AudioBecomingNoisyManager_ListenerImplementor.class, __md_methods);
	}

	public AudioBecomingNoisyManager_ListenerImplementor ()
	{
		super ();
		if (getClass () == AudioBecomingNoisyManager_ListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.Common.Audio.AudioBecomingNoisyManager+IListenerImplementor, Xamarin.AndroidX.Media3.Common", "", this, new java.lang.Object[] {  });
		}
	}

	public void onAudioBecomingNoisy ()
	{
		n_onAudioBecomingNoisy ();
	}

	private native void n_onAudioBecomingNoisy ();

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
