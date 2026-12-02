package crc64b53a6f6c1e1300c1;


public class MainActivity_SortDragGesture
	extends android.view.GestureDetector.SimpleOnGestureListener
	implements
		mono.android.IGCUserPeer
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onDown:(Landroid/view/MotionEvent;)Z:GetOnDown_Landroid_view_MotionEvent_Handler\n" +
			"n_onScroll:(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z:GetOnScroll_Landroid_view_MotionEvent_Landroid_view_MotionEvent_FFHandler\n" +
			"n_onLongPress:(Landroid/view/MotionEvent;)V:GetOnLongPress_Landroid_view_MotionEvent_Handler\n" +
			"";
		mono.android.Runtime.register ("TaoLive.Phone.MainActivity+SortDragGesture, TaoLive.Phone", MainActivity_SortDragGesture.class, __md_methods);
	}

	public MainActivity_SortDragGesture ()
	{
		super ();
		if (getClass () == MainActivity_SortDragGesture.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+SortDragGesture, TaoLive.Phone", "", this, new java.lang.Object[] {  });
		}
	}

	public MainActivity_SortDragGesture (crc64b53a6f6c1e1300c1.MainActivity p0)
	{
		super ();
		if (getClass () == MainActivity_SortDragGesture.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+SortDragGesture, TaoLive.Phone", "TaoLive.Phone.MainActivity, TaoLive.Phone", this, new java.lang.Object[] { p0 });
		}
	}

	public boolean onDown (android.view.MotionEvent p0)
	{
		return n_onDown (p0);
	}

	private native boolean n_onDown (android.view.MotionEvent p0);

	public boolean onScroll (android.view.MotionEvent p0, android.view.MotionEvent p1, float p2, float p3)
	{
		return n_onScroll (p0, p1, p2, p3);
	}

	private native boolean n_onScroll (android.view.MotionEvent p0, android.view.MotionEvent p1, float p2, float p3);

	public void onLongPress (android.view.MotionEvent p0)
	{
		n_onLongPress (p0);
	}

	private native void n_onLongPress (android.view.MotionEvent p0);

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
