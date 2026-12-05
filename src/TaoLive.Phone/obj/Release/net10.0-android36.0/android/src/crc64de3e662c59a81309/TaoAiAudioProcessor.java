package crc64de3e662c59a81309;


public class TaoAiAudioProcessor
	extends androidx.media3.common.audio.BaseAudioProcessor
	implements
		mono.android.IGCUserPeer
{

	public TaoAiAudioProcessor ()
	{
		super ();
		if (getClass () == TaoAiAudioProcessor.class) {
			mono.android.TypeManager.Activate ("TaoAi.TaoAiAudioProcessor, TaoAi", "", this, new java.lang.Object[] {  });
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

	public void onQueueEndOfStream ()
	{
		n_onQueueEndOfStream ();
	}

	private native void n_onQueueEndOfStream ();

	public void onFlush (androidx.media3.common.audio.AudioProcessor.StreamMetadata p0)
	{
		n_onFlush (p0);
	}

	private native void n_onFlush (androidx.media3.common.audio.AudioProcessor.StreamMetadata p0);

	public void onReset ()
	{
		n_onReset ();
	}

	private native void n_onReset ();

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
