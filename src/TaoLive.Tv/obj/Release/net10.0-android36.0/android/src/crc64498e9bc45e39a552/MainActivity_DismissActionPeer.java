package crc64498e9bc45e39a552;


public class MainActivity_DismissActionPeer
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.content.DialogInterface.OnDismissListener
{

	public MainActivity_DismissActionPeer ()
	{
		super ();
		if (getClass () == MainActivity_DismissActionPeer.class) {
			mono.android.TypeManager.Activate ("TaoLive.Tv.MainActivity+DismissActionPeer, TaoLive.Tv", "", this, new java.lang.Object[] {  });
		}
	}

	public void onDismiss (android.content.DialogInterface p0)
	{
		n_onDismiss (p0);
	}

	private native void n_onDismiss (android.content.DialogInterface p0);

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
