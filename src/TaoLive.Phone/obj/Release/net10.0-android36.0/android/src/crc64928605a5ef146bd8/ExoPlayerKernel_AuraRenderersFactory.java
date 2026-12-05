package crc64928605a5ef146bd8;


public class ExoPlayerKernel_AuraRenderersFactory
	extends androidx.media3.exoplayer.DefaultRenderersFactory
	implements
		mono.android.IGCUserPeer
{

	public ExoPlayerKernel_AuraRenderersFactory (android.content.Context p0)
	{
		super (p0);
		if (getClass () == ExoPlayerKernel_AuraRenderersFactory.class) {
			mono.android.TypeManager.Activate ("TaoLive.Kernel.Android.ExoPlayerKernel+AuraRenderersFactory, TaoLive.Kernel.Android", "Android.Content.Context, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

	public androidx.media3.exoplayer.audio.AudioSink buildAudioSink (android.content.Context p0, boolean p1, boolean p2)
	{
		return n_buildAudioSink (p0, p1, p2);
	}

	private native androidx.media3.exoplayer.audio.AudioSink n_buildAudioSink (android.content.Context p0, boolean p1, boolean p2);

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
