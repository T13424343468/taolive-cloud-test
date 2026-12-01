package crc64928605a5ef146bd8;


public class MediaPlayerKernel_ErrorListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.media.MediaPlayer.OnErrorListener
{

	public MediaPlayerKernel_ErrorListener ()
	{
		super ();
		if (getClass () == MediaPlayerKernel_ErrorListener.class) {
			mono.android.TypeManager.Activate ("TaoLive.Kernel.Android.MediaPlayerKernel+ErrorListener, TaoLive.Kernel.Android", "", this, new java.lang.Object[] {  });
		}
	}

	public boolean onError (android.media.MediaPlayer p0, int p1, int p2)
	{
		return n_onError (p0, p1, p2);
	}

	private native boolean n_onError (android.media.MediaPlayer p0, int p1, int p2);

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
