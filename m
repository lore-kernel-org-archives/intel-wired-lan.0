Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4708A606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 09:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FjB9wruM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKLS3U6G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C87F40635;
	Mon,  7 Dec 2026 09:57:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tfU8X-JXOWZR; Mon,  7 Dec 2026 09:57:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D59C4068E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796637422;
	b=CqYUhoDS6FE+u/z+Cw1p5E1S6sJCiYco6RBhJ8rr1RxCz3rqRF+V5thDJ2w9nbrnsXu5
	 UvG8/KDhYCVFP6Hroxei34cy7RMiuKjw7wW41rQ1trcmWYZOEwpZM+w1Ebi1fR0QCwt2w
	 O+LG2reFpQ/U9t5V8yI31LXv8KoPD2bCOZVeWd7hrPOo+6n1vLTc+3oH+uDJTpK/SKB1J
	 f6Fqk0KO4S4ion5zWxDKrpkQsR4224ROguFWriHfitsSp5VToqAkQerCgeH17v4GX8oNx
	 ut+nTB2utISxq/x+g1vn9vr8WsJNqqkpaW/VYiwv4NlRSYhL9qs7ASLdOGfI+JXO/Fg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637422;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:Date:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=A8AmkWgrUE9DwQJv2/AJvWav56v+ZwneKXb92L3GzkY=;
	b=sZQTc6s6PTqh9ISbSOzPr0bTnU39YqP/SVLZR1qWWHZzvE2zxvcsLCDPEttFXHspnw7t
	 EptWaZ7sGxWMjl23p5t0myOVjFXoqRSusI6MXIH6eg6FGARRQSP8OSHcj/JU5ZyZFIpD/
	 pL2cG1mp09CZOs4FuutYQxf+g2bE4dYUCvgkfO420iqHxighyctDF3N2v1qoqFzyldaw3
	 mVrKJEN4yRfQaMyao5PX4t49jpVkZ9KLzBm7hcmhSOiLNnHCg6E6WRTrcOd2YA5HfZ01m
	 iRujCpEkW4ZqeyjMSZNUU2mbv8HjQYLwKJBL7zudRAA/65VITClcLWiqkBG1p4FQq8A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKLS3U6G;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796637422;
	bh=A8AmkWgrUE9DwQJv2/AJvWav56v+ZwneKXb92L3GzkY=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=FjB9wruMb+nQm2cper9oGEjQYnSN6ZedJuXqHL/GLhI8T0UIhsfhuP1hiIw3j8owe
	 wdq0QhGGQEJE0re3kMs8RAEio7WarapJQ1CcJVQBeYUkEiHltjTLeQ6CQu/CNB+0mA
	 E0HqPp8mL7x6EBlzo9Q5ku6m74MqQalFvz77/s/9dqN27kLtKPp3mU0PbLS0pk/zZD
	 0nPQSUe7FLezMYXqQbk/kdcIMWENisH+i+mXfNqHFTqBoSbfgrzNEsrCLTMfDiHK34
	 I9RtDCqfmhgxtk3DuEc+hfQBlL2AiF9IMbqyaVF5EdV0p3St1j7+t0rwkMzYTHBkem
	 AjXmF6dt+hv5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D59C4068E;
	Mon,  7 Dec 2026 09:57:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FF5B36A
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:57:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 057024068E
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:57:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HgnLixiEQZZ9 for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 09:56:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ED01C40635
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=cKLS3U6G
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ED01C40635
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:56:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DF42644676;
 Mon,  7 Dec 2026 09:56:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45E51F0093B;
 Mon,  7 Dec 2026 09:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796637416;
 bh=A8AmkWgrUE9DwQJv2/AJvWav56v+ZwneKXb92L3GzkY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cKLS3U6GkblbTIDtzyalcIFoOAlkH8aoFrd2zGpINrcjlXjKahpmt+lsFY3ca34Wr
 FWv2B/zVrifn8GWSP4Wu5HIlOoWwYzeNKScIKh+UBBSXNOPWg1wrXukr0hADhvilCL
 qCZ5jon1ZYMlKJvd/hYPf2pF6MZcIvpxJA+wNQsJkD3r5UbCby6HJhWRDvZG4rOIqi
 fLj3i4sNlAIqMS7++N9kytWUQb1QlBU72q3kyRMvPdgghG0cKPPhNQN3HgM5NnMkz5
 5Q/soQOdSfJKH+nCpfkrVhBINzD8RUlAMaqYTaOmHouXtCIblpuSDfCJPXr648TCej
 J/3kzdIuV0xtQ==
Message-ID: <sashiko-outbox-253743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] iavf: restore queues after failed VF reset
To: "Alexander Lopintsev" <cldlss@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179655097810.61544.14647861531102693295.iavf-v2@gmail.com>
References: <179655097810.61544.14647861531102693295.iavf-v2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:56:56 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] iavf: unbounded 2s retry loop in watchdog on queue restart
  failure
- [Medium] iavf: stale is_primary flag on surviving filters in
  iavf_reinit_mac_filters()
- [Medium] iavf: rearming acked MAC filters in iavf_reinit_mac_filters()
  hits PF limit
- [Medium] iavf: iavf_finish_config() starts queues with config AQ flags
  pending
- [Low] iavf: skip finish_config in watchdog when detached or reset
  pending
--

commit b7012fc2356631ff5b5127274c35347c063e1b7e
Author: Alexander Lopintsev <cldlss@gmail.com>

iavf: restore queues after failed VF reset

This commit restarts data queues and reconciles MAC filters from
iavf_finish_config() when an administratively up VF recovers into
__IAVF_DOWN after a failed reset, with retries scheduled from
iavf_watchdog_step().

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/et=
hernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3f..47be929c019fe 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c

[ ... ]

> @@ -1311,6 +1315,74 @@ static void iavf_clear_mac_filters(struct iavf_ada=
pter *adapter)
>  	spin_unlock_bh(&adapter->mac_vlan_list_lock);
>  }
> =20
> +/* Reconcile the current address set without losing pending PF updates. =
*/
> +static int iavf_reinit_mac_filters(struct iavf_adapter *adapter)
> +{

[ ... ]

> +	list_for_each_entry_safe(f, ftmp, &adapter->mac_filter_list, list) {
> +		if (!f->remove) {
> +			/* A previous ADD may have failed before reaching the PF. */
> +			f->add =3D true;
> +			f->add_handled =3D false;
> +		} else if (f->add && f->is_new_mac && !f->add_handled) {

[Severity: Medium]
Can surviving filters here retain a stale f->is_primary flag if
adapter->hw.mac.addr changed during VF recovery?

If iavf_set_rx_mode() populated entries while adapter->hw.mac.addr still
held the old MAC, neither this loop nor iavf_add_filter() refreshes
f->is_primary.  iavf_set_mac_addr_type() then sends inverted PRIMARY/EXTRA
types, which can make ice_vfhw_mac_add() overwrite the VF's hardware MAC.

Setting f->is_primary =3D ether_addr_equal(f->macaddr, adapter->hw.mac.addr)
in the !f->remove branch would avoid this.

[Severity: Medium]
Does unconditionally re-arming f->add on already-acknowledged filters break
untrusted ice VFs with more than 9 MAC filters?

If queue setup fails after iavf_reinit_mac_filters(), the watchdog still
acknowledges those N filters before retrying.  Replaying them hits the
(vf->num_mac + al->num_elements) > ICE_MAX_MACADDR_PER_VF (18) check in
ice_vc_handle_mac_addr_msg() before deduplication, rejecting the batch.

iavf_mac_add_reject() then frees any newly added filters while
netdev->uc/mc keeps sync_cnt set, permanently dropping those addresses.
Only re-arming entries with (f->add || !f->add_handled) would still cover
local send failures without replaying acknowledged filters.

[ ... ]

> @@ -2027,33 +2101,45 @@ static void iavf_finish_config(struct work_struct=
 *work)

[ ... ]

> +		} else if ((netdev->flags & IFF_UP) && netif_device_present(netdev) &&
> +			   adapter->current_op =3D=3D VIRTCHNL_OP_UNKNOWN &&
> +			   !(adapter->flags & (IAVF_FLAG_PF_COMMS_FAILED |
> +					       IAVF_FLAG_RESET_PENDING |
> +					       IAVF_FLAG_RESET_NEEDED)) &&
> +			   !test_bit(__IAVF_IN_REMOVE_TASK, &adapter->crit_section)) {
> +			/* The netdev kept IFF_UP while the VF was down. */
> +			adapter->flags |=3D IAVF_FLAG_QUEUES_DISABLED;
> +			err =3D iavf_start_queues(adapter, true);
> +			if (err)
> +				netdev_err(netdev, "Failed to restart queues after VF reinitializati=
on: %d\n",
> +					   err);
>  		}

[Severity: Medium]
Should this guard also check that IAVF_FLAG_AQ_GET_CONFIG and
IAVF_FLAG_AQ_EXTENDED_CAPS are not pending in adapter->aq_required?

When iavf_reset_step() runs in __IAVF_DOWN with IFF_UP set, it queues both
flags.  iavf_virtchnl_completion() later schedules finish_config while
GET_SUPPORTED_RXDIDS and GET_PTP_CAPS are still pending, so
iavf_configure_rx() programs adapter->rxdid from stale capability fields.

Similarly, if iavf_reinit_interrupt_scheme() schedules finish_config before
GET_VF_RESOURCES runs, iavf_reinit_mac_filters() re-adds the old primary
MAC and VIRTCHNL_OP_GET_VF_RESOURCES can leave duplicate primary entries
in adapter->mac_filter_list when the PF changes the MAC.

Guarding on !(adapter->aq_required & (IAVF_FLAG_AQ_GET_CONFIG |
IAVF_FLAG_AQ_EXTENDED_CAPS)) defers startup until negotiation completes.

[ ... ]

> @@ -2974,6 +3060,11 @@ static int iavf_watchdog_step(struct iavf_adapter =
*adapter)
>  	case __IAVF_RESETTING:
>  		return 2000;
>  	case __IAVF_DOWN:
> +		/* Retry recovery, including a restart skipped before resume attach. */
> +		if (netif_running(adapter->netdev) && !adapter->current_op &&
> +		    !adapter->aq_required)
> +			iavf_schedule_finish_config(adapter);
> +		fallthrough;

[Severity: Low]
Could this also check netif_device_present(adapter->netdev) and
!(adapter->flags & (IAVF_FLAG_RESET_PENDING | IAVF_FLAG_RESET_NEEDED))?

Otherwise, while a VF stays detached (for example if iavf_resume() fails
before netif_device_attach()) or has a reset pending, the watchdog wakes
finish_config every 2 seconds to take rtnl_lock() and netdev_lock() and
update queue counts only to skip iavf_start_queues().

[Severity: Medium]
What prevents this from spinning in an unbounded 2-second retry loop if
iavf_start_queues() fails persistently (for example with -ENOMEM or IRQ
exhaustion)?

Each retry acquires global rtnl_lock(), allocates and frees Tx/Rx DMA
rings, calls synchronize_irq() per queue vector under rtnl_lock() via
iavf_irq_disable(), replays MAC filter additions to the PF, and logs an
unratelimited netdev_err() from iavf_finish_config().

Adding a retry cap or exponential backoff (and ratelimiting the error log)
would avoid sustained rtnl_lock() contention and log flooding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179655097810.61544.=
14647861531102693295.iavf-v2@gmail.com?part=3D1
