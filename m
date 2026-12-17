Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43579606A336
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OW8vgxUj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQPUXeKc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2675840C10;
	Thu, 17 Dec 2026 10:24:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z3JjJTRDB7Pw; Thu, 17 Dec 2026 10:24:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3B9E440C06
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503060;
	b=relGytTHJCWVxhWafOVTWmc+9UGG7FuC2LW+FuO5cIlqJ6daN1Wc02++T6/f4+gGvT+u
	 R4WSCP4qTn4+VtQXVbrSBgYLgiFG0XO2J3f2RMzK2T7q7f2X33blG/787YOumWWj9j0yC
	 G6uH61oicoi/0VoKscSyxAZgbUDxibrnhpLVcgeof8mdb+EbcGrx3+yY4NbYOJ6kjYaVm
	 fwnNhQHlc9+CCQ5SRt3l8tWOBR+owas8zS6dIyLkp59aJKuxjayPLM/ybBakX1YzSzv07
	 iR49I0slEW8iiqzRU5CqRuO3rXXE6xN/wBQQuDDIv5SzGYXbiu/49GyOllvZEBgcFrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503060;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=tV5C/hX+HXFSEhl/CfoAtDMS3Ni8PaO9AB3pO/2i1/k=;
	b=Vx1vN2M1iUDLxAjw9vtUgRhMAedQ7t5AvKc1Tx4nV3aIXzR1JTEqrI0UGp1oV/iETJRQ
	 EMstBclLimD4VLgdw0TRWjbB5SO3IAPeP5lyV5EQlY44ccn/cU734BfV9palKfb2wcEJ5
	 HyA+SgzFa1xlKTvn1JIwwm/lpwvoXMkfhVA+BMru4dZGG7LmRXtruQuYUrmUYRufBg+n9
	 IAvp0j1YAIAPn/9w+MwvAFjrseFTR9XfHdSENo1vzrMLDqyjEEDezSGgZaM3s6qkNqWS6
	 8wPe5fU1qvOwKVaQ5sZ1c5VJaBaWm8M9PKkY88T2VWLEWJ+CB3XbwnfPvk1Mo+YdGig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797503060;
	bh=tV5C/hX+HXFSEhl/CfoAtDMS3Ni8PaO9AB3pO/2i1/k=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=OW8vgxUjKG1kfu9VL6+XWC9kxGjLscoNyMPK74YX25s77mL3i5pR5zPNhMeDqCKWO
	 lKjwC5q2APQj79VWAcYl/r2WBgvUibS946BwgK6ho4Rcq6gSYUKV86sHnpK9nmSAic
	 h6Lak6bVgZVuiCtQbd9zxBqa8UyUCUPBiYu+2wzCT4a5LNg1bE3Vm4bYcYweBzVT0f
	 WuIl5aSvcy/UhbsolAZ7+RIMV9brs9+4Xuy/LEHSNbtZfV3NVvhWlX/4ksYNxWYp/E
	 5mPyjIgJQlBJJstF5kbx4LJtHi24ymLlClDpgwLOcAnNOBeFwL4dygAgkL2CrCGNI7
	 JS47HtMxJ/5sA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B9E440C06;
	Thu, 17 Dec 2026 10:24:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0BFEE105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EE68060EAA
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ImTRbvvKDlzG for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C9AB360AE3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=jQPUXeKc
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C9AB360AE3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 86DDD60619;
 Thu, 17 Dec 2026 10:24:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239191F00936;
 Thu, 17 Dec 2026 10:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503055;
 bh=tV5C/hX+HXFSEhl/CfoAtDMS3Ni8PaO9AB3pO/2i1/k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jQPUXeKcJhV5kSrla60movY13MUJoqmBy4fA94HgVj+dQHP+/vuUc1xWjb9Irbieu
 VQZbTVE+z/GofrPqMcdP+c91434Xj8lhw/zcyXx9yjpc+MDdvn45LxonjM79teu2wB
 mmJAXzu2IZyZtxhRvuyGRLdp5n0GJxyF29Jp/d9NQgsUFeSvai1zoNlzH1veX4+Pim
 ezr9CBhS2/j6fFa2mEBwKIyHNZThmtE7ljRkijnOJuVCxeGbmE61rnIdwQ9BQ5eKsp
 UMLIyC+PhNBWlBI1GlJfCsR/1ErLKhfBBFk8LQIj6FfpCh01JIiu2MWoTcjW2TmfD9
 v89UzpcGYnOMg==
Message-ID: <sashiko-outbox-275040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v9 2/6] igb: resume the device before changing XDP
 or XSK settings
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261216102346.2580138-3-antonio@mandelbit.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-3-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:24:14 +0000
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] igb: RTNL deadlock and rpm_lock inversion via
  pci_disable_sriov() on resume
- [Medium] igb: igb_xdp_setup() skips frame size check when
  num_rx_queues is 0
- [Medium] igb: system resume holds global rtnl_lock() across
  igb_reset()
--

commit ea6a1732307047ca830fa25da76f8fab39e0115b
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: resume the device before changing XDP or XSK settings

This commit resumes the device during igb_xdp(), adds adapter->rpm_lock to
serialize igb_xdp() with runtime resume ring rebuilds, and moves rtnl_lock()
before igb_init_interrupt_scheme() in system resume.  It also handles failed
resumes where rings lack resources and checks unconfigured rings against
igb_rx_max_bufsz().

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index c8123f07eea47..d11bb83ff70ab 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -2895,15 +2905,32 @@ static int igb_xdp_setup(struct net_device *dev, =
struct netdev_bpf *bpf)
>  	bool running =3D netif_running(dev);
>  	bool need_reset;
> =20
> -	/* verify igb ring attributes are sufficient for XDP */
> -	for (i =3D 0; i < adapter->num_rx_queues; i++) {
> +	ASSERT_RTNL();
> +	lockdep_assert_held(&adapter->rpm_lock);
> +
> +	/* After a failed resume the device is detached and its rings have no
> +	 * resources, and igb_close() wouldn't close it: only update the
> +	 * software state
> +	 */
> +	if (running && !netif_device_present(dev) &&
> +	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
> +		running =3D false;
> +
> +	/* verify igb ring attributes are sufficient for XDP when adding or
> +	 * replacing a program. Rings without resources, e.g. allocated by a
> +	 * resume while the device is down, aren't configured yet: they get
> +	 * large buffers if needed then.
> +	 */
> +	for (i =3D 0; prog && i < adapter->num_rx_queues; i++) {
>  		struct igb_ring *ring =3D adapter->rx_ring[i];
> +		unsigned int bufsz =3D ring->desc ? igb_rx_bufsz(ring) :
> +						  igb_rx_max_bufsz(adapter);
> =20
> -		if (frame_size > igb_rx_bufsz(ring)) {
> +		if (frame_size > bufsz) {
>  			NL_SET_ERR_MSG_MOD(bpf->extack,
>  					   "The RX buffer size is too small for the frame size");
>  			netdev_warn(dev, "XDP RX buffer size %d is too small for the frame si=
ze %d\n",
> -				    igb_rx_bufsz(ring), frame_size);
> +				    bufsz, frame_size);
>  			return -EINVAL;
>  		}
>  	}

[Severity: Medium]
Can igb_xdp_setup() skip the frame size check when adapter->num_rx_queues
is zero?

After a runtime resume fails before igb_init_interrupt_scheme() succeeds,
adapter->num_rx_queues stays zero.  The check just above anticipates that
state, but the loop executes zero iterations and never compares frame_size
against igb_rx_max_bufsz(adapter).

If an XDP program is attached while the device has a jumbo MTU in that
state, a later successful resume or open brings the interface up with XDP
enabled on a jumbo MTU.  Because igb_setup_srrctl() caps hardware Rx
buffers at 2048 or 3072 bytes, jumbo frames will span multiple descriptors
while igb only supports single-buffer XDP, breaking XDP filtering.

Checking frame_size against igb_rx_max_bufsz(adapter) when prog is set and
num_rx_queues is zero would close this gap.

[ ... ]

> @@ -9632,9 +9678,19 @@ static int __igb_resume(struct device *dev, bool r=
pm)
>  	pci_enable_wake(pdev, PCI_D3hot, 0);
>  	pci_enable_wake(pdev, PCI_D3cold, 0);
> =20
> +	/* Don't let RTNL holders that use the rings (e.g. XDP and XSK changes)
> +	 * see them being rebuilt. A runtime resume can't take RTNL, as RTNL
> +	 * holders resume the device synchronously: it takes rpm_lock instead.
> +	 */
> +	if (rpm)
> +		mutex_lock(&adapter->rpm_lock);
> +	else
> +		rtnl_lock();
> +
>  	if (igb_init_interrupt_scheme(adapter, true)) {
>  		dev_err(&pdev->dev, "Unable to allocate memory for queues\n");
> -		return -ENOMEM;
> +		err =3D -ENOMEM;
> +		goto unlock;
>  	}

[Severity: High]
Does holding rtnl_lock() or adapter->rpm_lock across
igb_init_interrupt_scheme() deadlock when MSI-X allocation fails with
SR-IOV enabled?

When pci_enable_msix_range() fails in igb_set_interrupt_capability() and
adapter->vf_data is set, the fallback calls pci_disable_sriov().  That
removes each VF synchronously via pci_stop_and_remove_bus_device(), which
calls igbvf_remove() -> unregister_netdev() -> rtnl_lock().

On system resume, __igb_resume() already holds rtnl_lock(), so this
self-deadlocks on rtnl_mutex.  On runtime resume, it holds rpm_lock and
acquires rtnl_lock(), inverting the RTNL -> rpm_lock order used by
igb_xdp():

CPU0                              CPU1
----                              ----
lock(rtnl_mutex)
                                  lock(&adapter->rpm_lock)
lock(&adapter->rpm_lock)
                                  lock(rtnl_mutex)

 *** DEADLOCK ***

CPU0: igb_xdp()
CPU1: __igb_resume() -> igb_init_interrupt_scheme() ->
      igb_set_interrupt_capability() -> pci_disable_sriov() ->
      ... -> igbvf_remove() -> unregister_netdev()

> =20
>  	igb_reset(adapter);

[Severity: Medium]
Should system resume avoid holding the global rtnl_lock() across
igb_reset()?

PCI devices run system resume asynchronously, so moving rtnl_lock() before
igb_reset() serializes multi-port igb cards and other NICs on the global
lock.  igb_reset() sleeps for 10 to 400+ ms per port (for example,
usleep_range() in igb_reset_hw_82575() and msleep(300) in
igb_setup_copper_link_82575()), turning parallel resets into sequential
waits on multi-port hosts.

Runtime resume still runs igb_reset() without rtnl_lock(), and
ixgbe_resume() runs ixgbe_reset() before acquiring rtnl_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102346.2580=
138-1-antonio@mandelbit.com?part=3D2
