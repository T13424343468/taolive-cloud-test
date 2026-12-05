package crc64928605a5ef146bd8;


public class MediaPlayerKernel_CompletionListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.media.MediaPlayer.OnCompletionListener
{

	public MediaPlayerKernel_CompletionListener ()
	{
		super ();
		if (getClass () == MediaPlayerKernel_CompletionListener.class) {
			mono.android.TypeManager.Activate ("TaoLive.Kernel.Android.MediaPlayerKernel+CompletionListener, TaoLive.Kernel.Android", "", this, new java.lang.Object[] {  });
		}
	}

	public void onCompletion (android.media.MediaPlayer p0)
	{
		n_onCompletion (p0);
	}

	private native void n_onCompletion (android.media.MediaPlayer p0);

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
