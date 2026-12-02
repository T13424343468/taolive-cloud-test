package mono.androidx.media3.exoplayer;


public class CodecParametersChangeListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.exoplayer.CodecParametersChangeListener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onCodecParametersChanged:(Landroidx/media3/exoplayer/CodecParameters;)V:GetOnCodecParametersChanged_Landroidx_media3_exoplayer_CodecParameters_Handler:AndroidX.Media3.ExoPlayer.ICodecParametersChangeListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"";
		mono.android.Runtime.register ("AndroidX.Media3.ExoPlayer.ICodecParametersChangeListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", CodecParametersChangeListenerImplementor.class, __md_methods);
	}

	public CodecParametersChangeListenerImplementor ()
	{
		super ();
		if (getClass () == CodecParametersChangeListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.ExoPlayer.ICodecParametersChangeListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", "", this, new java.lang.Object[] {  });
		}
	}

	public void onCodecParametersChanged (androidx.media3.exoplayer.CodecParameters p0)
	{
		n_onCodecParametersChanged (p0);
	}

	private native void n_onCodecParametersChanged (androidx.media3.exoplayer.CodecParameters p0);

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
