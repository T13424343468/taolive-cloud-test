package mono.androidx.media3.exoplayer.audio;


public class AudioTrackAudioOutput_CapabilityChangeListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.exoplayer.audio.AudioTrackAudioOutput.CapabilityChangeListener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onRecoverableWriteError:()V:GetOnRecoverableWriteErrorHandler:AndroidX.Media3.ExoPlayer.Audio.AudioTrackAudioOutput+ICapabilityChangeListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"n_onRoutedDeviceChanged:(Landroid/media/AudioDeviceInfo;)V:GetOnRoutedDeviceChanged_Landroid_media_AudioDeviceInfo_Handler:AndroidX.Media3.ExoPlayer.Audio.AudioTrackAudioOutput+ICapabilityChangeListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"";
		mono.android.Runtime.register ("AndroidX.Media3.ExoPlayer.Audio.AudioTrackAudioOutput+ICapabilityChangeListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", AudioTrackAudioOutput_CapabilityChangeListenerImplementor.class, __md_methods);
	}

	public AudioTrackAudioOutput_CapabilityChangeListenerImplementor ()
	{
		super ();
		if (getClass () == AudioTrackAudioOutput_CapabilityChangeListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.ExoPlayer.Audio.AudioTrackAudioOutput+ICapabilityChangeListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", "", this, new java.lang.Object[] {  });
		}
	}

	public void onRecoverableWriteError ()
	{
		n_onRecoverableWriteError ();
	}

	private native void n_onRecoverableWriteError ();

	public void onRoutedDeviceChanged (android.media.AudioDeviceInfo p0)
	{
		n_onRoutedDeviceChanged (p0);
	}

	private native void n_onRoutedDeviceChanged (android.media.AudioDeviceInfo p0);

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
