package crc64928605a5ef146bd8;


public class MediaPlayerKernel_PreparedListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.media.MediaPlayer.OnPreparedListener
{

	public MediaPlayerKernel_PreparedListener ()
	{
		super ();
		if (getClass () == MediaPlayerKernel_PreparedListener.class) {
			mono.android.TypeManager.Activate ("TaoLive.Kernel.Android.MediaPlayerKernel+PreparedListener, TaoLive.Kernel.Android", "", this, new java.lang.Object[] {  });
		}
	}

	public void onPrepared (android.media.MediaPlayer p0)
	{
		n_onPrepared (p0);
	}

	private native void n_onPrepared (android.media.MediaPlayer p0);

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
