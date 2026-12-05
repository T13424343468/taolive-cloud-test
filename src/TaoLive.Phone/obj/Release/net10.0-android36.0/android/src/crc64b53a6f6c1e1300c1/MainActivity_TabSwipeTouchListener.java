package crc64b53a6f6c1e1300c1;


public class MainActivity_TabSwipeTouchListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.view.View.OnTouchListener
{

	public MainActivity_TabSwipeTouchListener ()
	{
		super ();
		if (getClass () == MainActivity_TabSwipeTouchListener.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+TabSwipeTouchListener, TaoLive.Phone", "", this, new java.lang.Object[] {  });
		}
	}

	public MainActivity_TabSwipeTouchListener (android.view.GestureDetector p0)
	{
		super ();
		if (getClass () == MainActivity_TabSwipeTouchListener.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+TabSwipeTouchListener, TaoLive.Phone", "Android.Views.GestureDetector, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

	public boolean onTouch (android.view.View p0, android.view.MotionEvent p1)
	{
		return n_onTouch (p0, p1);
	}

	private native boolean n_onTouch (android.view.View p0, android.view.MotionEvent p1);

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
