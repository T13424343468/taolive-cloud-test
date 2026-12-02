package crc64928605a5ef146bd8;


public class MediaPlayerKernel_InfoListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.media.MediaPlayer.OnInfoListener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onInfo:(Landroid/media/MediaPlayer;II)Z:GetOnInfo_Landroid_media_MediaPlayer_IIHandler:Android.Media.MediaPlayer+IOnInfoListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=null\n" +
			"";
		mono.android.Runtime.register ("TaoLive.Kernel.Android.MediaPlayerKernel+InfoListener, TaoLive.Kernel.Android", MediaPlayerKernel_InfoListener.class, __md_methods);
	}

	public MediaPlayerKernel_InfoListener ()
	{
		super ();
		if (getClass () == MediaPlayerKernel_InfoListener.class) {
			mono.android.TypeManager.Activate ("TaoLive.Kernel.Android.MediaPlayerKernel+InfoListener, TaoLive.Kernel.Android", "", this, new java.lang.Object[] {  });
		}
	}

	public boolean onInfo (android.media.MediaPlayer p0, int p1, int p2)
	{
		return n_onInfo (p0, p1, p2);
	}

	private native boolean n_onInfo (android.media.MediaPlayer p0, int p1, int p2);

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
