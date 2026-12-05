package crc64928605a5ef146bd8;


public class ExoPlayerKernel_AudioGateProcessor
	extends androidx.media3.common.audio.BaseAudioProcessor
	implements
		mono.android.IGCUserPeer
{

	public ExoPlayerKernel_AudioGateProcessor ()
	{
		super ();
		if (getClass () == ExoPlayerKernel_AudioGateProcessor.class) {
			mono.android.TypeManager.Activate ("TaoLive.Kernel.Android.ExoPlayerKernel+AudioGateProcessor, TaoLive.Kernel.Android", "", this, new java.lang.Object[] {  });
		}
	}

	public androidx.media3.common.audio.AudioProcessor.AudioFormat onConfigure (androidx.media3.common.audio.AudioProcessor.AudioFormat p0)
	{
		return n_onConfigure (p0);
	}

	private native androidx.media3.common.audio.AudioProcessor.AudioFormat n_onConfigure (androidx.media3.common.audio.AudioProcessor.AudioFormat p0);

	public void queueInput (java.nio.ByteBuffer p0)
	{
		n_queueInput (p0);
	}

	private native void n_queueInput (java.nio.ByteBuffer p0);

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
