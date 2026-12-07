Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7534A606A32D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 23:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=n7nIvjWP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hu8ZhvgO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 52AFA80EA9;
	Mon,  7 Dec 2026 23:57:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b51FWKeAQHZ1; Mon,  7 Dec 2026 23:57:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6CB758101A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796687861;
	b=Dv9lMC7X/Tj4Zbuop/dPFgjllNZG/0r9/eNGKat7s9JiNunBuWiq/A9HFulO6B0SRU79
	 GQU5xSmMHL6SRmqF92ngMH0bvTqzVCfSnql/2rcn+wgoPV7pJ77sqe757KBSWDprFMvgt
	 bqmJtaloii63DcfyqOQ2+e0o4kRT3l1rn4KRQYOVMA9oT/hDSpxXhLL7vjAo1Ztei4Ewq
	 5Na04DlBWDxN8ohOdQnQh5xnZpnyS0Hlalwbfv9lFcWmSfbgkUFv4IMB11JJ+j0vObAc8
	 Upa0xxVz8soYMNpi6LfQEPlxBXHlrBkeJ6AmNf/AKKzjzPvS2vY10Bwpv6aQ8OGRKNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796687861;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:Date:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=eUYmPKTzO7iptQ0D/14JaTtrRFH9dEssEmbnQxWS3cU=;
	b=qNPLep/6H/AVCXYawxvHhUJ9XtAguIaXb8gGA4DpBMM6GrAughJJWK9oS7TyvKpPpCpw
	 mR5HVea+s09q+cRl7g5m2gRQrRMqO6z4/oFjgEbQ30JDQtSpJURLNsZYPjGG6NOep0RK3
	 YOMtfo9Lb1XAp8PSVVSxw8xWNLhBgYx3GAA0c4lygjVxixfVm4eutaXkhgGL5b2hU4pJY
	 YnaDVrFTB/NF3NN7R0TmP22gNrNZinafOG+7bFw2je2wkOhuWvNelb/YN4YLmzXuRLqHr
	 Tt0oZQ064+jywsSlcKQShBfRSU8KQnFu5gKe+P1mo4Ve9nXM+PX6EuvvyVJEmS0ohIg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hu8ZhvgO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796687861;
	bh=eUYmPKTzO7iptQ0D/14JaTtrRFH9dEssEmbnQxWS3cU=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=n7nIvjWPpb4PBf7XC5SVt3fXm1P3bc3XbIP/LFd60t49voJOaH4WsMb15FR4gnC2D
	 sWWpezMOLoA0Xpcefvr4dh3+hRONeGBKzo9M1JvFjAmN69YRmf2mNY62R5oNqiBolq
	 eM98BNWOSx/W0v2CWQahI2qb3Qbbmf4d6G1XWp/QSa125kJK0cpyrg0fMy26qkFqyj
	 2kZrKOupEPe+4vu7cyuWebtRVo2bRw/ElRAtB4VhXaxLIU2/dmDrgTldeVRmTc1O3m
	 Ac7PJfgoxB4tkiGGEAkjQiMPN3gdcfpv1Xw37Rp1hnurROlV96a9UY7Ap2zCOfllpv
	 LwW9CDYIXTeLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6CB758101A;
	Mon,  7 Dec 2026 23:57:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 78CB695F
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 23:57:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6A0FD8101A
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 23:57:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w_TRk0H23bvX for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 23:57:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 69AD580EA9
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Hu8ZhvgO
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 69AD580EA9
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 23:57:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9CB8D613AA;
 Mon,  7 Dec 2026 23:57:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43B4C1F0093B;
 Mon,  7 Dec 2026 23:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796687856;
 bh=eUYmPKTzO7iptQ0D/14JaTtrRFH9dEssEmbnQxWS3cU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Hu8ZhvgOZCMiMhvq01gPnSA69EKavASLfvfuOakooCNysr9Bv8EI8ap0buv3A5Wip
 Thn51aBlUnG0pSQv1aBkMUAAWCEI7JPsy5HmPj1c14MvIb4HQg49XpI66zTTB8eXMZ
 UNlegwcMjI64fmkJ9OYGc4BeJeyKe4s2V1IZdI3GDKhekikqOC2mFR+1+XM/ywl/u2
 OD2pd7K6WK01YQA2rkxfySB1/z8Osi4HGgyKy3PEyt4bWN+03j/lcrIE2fJGsS4uPL
 bPJAb4yf/piIayOeVf+7A1AWSMUI80BsZ/TkiGXbXy15wRAJVbFyRwB5xTLLZ1I4vW
 8Ua6y14AOEv9g==
Message-ID: <sashiko-outbox-255422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2 2/2] e100: fix NULL dereference in
 e100_tx_clean() from netpoll
To: "SeungJong Ha" <engineer.jjhama@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261207-e100-cbs-uaf-v2-2-0bc54dff5d0f@gmail.com>
References: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
 <20261207-e100-cbs-uaf-v2-2-0bc54dff5d0f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:57:35 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] e100: e100_netpoll() still races with e100_down(), e100_up(),
  and self-tests
- [Low] e100: unlocked cb_to_clean and cbs_avail writes in
  e100_alloc_cbs()
--

commit 2572d5ffdec0f3a7449ce3dc2171d035e14415eb
Author: SeungJong Ha <engineer.jjhama@gmail.com>

e100: fix NULL dereference in e100_tx_clean() from netpoll

This commit adds a NULL check on cb before dereferencing cb->status in
e100_tx_clean() so that netpoll calls during e100_down()/e100_up() do not
crash when nic->cb_to_clean is NULL.

> e100_clean_cbs() and e100_alloc_cbs() update cb_to_clean under cb_lock,
> which e100_tx_clean() holds, so it sees either NULL or a valid list.

[Severity: Low]
Does e100_alloc_cbs() actually hold cb_lock for all updates to cb_to_clean
and cbs_avail?

While the final ring publication is under cb_lock, the earlier reset runs
unlocked:

drivers/net/ethernet/intel/e100.c:e100_alloc_cbs() {
    ...
	nic->cuc_cmd =3D cuc_start;
	nic->cb_to_use =3D nic->cb_to_send =3D nic->cb_to_clean =3D NULL;
	nic->cbs_avail =3D 0;
    ...
}

When e100_alloc_cbs() runs with the interface up (e.g. via
e100_set_ringparam()), another CPU can hold cb_lock and read cb_to_clean
in e100_netpoll() -> e100_tx_clean() or cbs_avail in
e100_set_multicast_list() -> e100_exec_cb().

Because those fields are already NULL and 0, this will not crash, but it
is a KCSAN data race and contradicts the commit message.  Dropping the
redundant unlocked stores or moving them under cb_lock would keep the
locking consistent.

> diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/int=
el/e100.c
> index 9408f1528107b..a751b88674bd9 100644
> --- a/drivers/net/ethernet/intel/e100.c
> +++ b/drivers/net/ethernet/intel/e100.c
> @@ -1814,7 +1814,7 @@ static int e100_tx_clean(struct nic *nic)
> =20
>  	/* Clean CBs marked complete */
>  	for (cb =3D nic->cb_to_clean;
> -	    cb->status & cpu_to_le16(cb_complete);
> +	    cb && (cb->status & cpu_to_le16(cb_complete));
>  	    cb =3D nic->cb_to_clean =3D cb->next) {
>  		dma_rmb(); /* read skb after status */
>  		netif_printk(nic, tx_done, KERN_DEBUG, nic->netdev,

[Severity: High]
Can e100_netpoll() still unmask freed interrupts and race with e100_up()
and self-tests when e100_tx_clean() skips a NULL cb_to_clean?

e100_down() disables NAPI and frees the IRQ without calling
netpoll_poll_disable(), and netpoll_poll_dev() calls e100_netpoll()
without checking NAPI state.  On the ethtool -G reproducer, skipping the
NULL dereference lets e100_netpoll() unmask interrupts after free_irq():

e100_set_ringparam()
  e100_down()
    napi_disable()
    e100_hw_reset()
    free_irq()
  netif_info()
    ...
      e100_netpoll()
        e100_intr()
        e100_tx_clean()  <-- skips NULL cb_to_clean
        e100_enable_irq()  <-- unmasks IRQ after free_irq()

Unmasking interrupts with no handler registered risks unhandled shared
level-triggered PCI interrupt storms, and e100_intr() runs unsynchronized
while NAPI is disabled.

The cb check also leaves two races while cb_to_clean is non-NULL.  During
offline ethtool -t, e100_loopback_test() transmits skb and sleeps before
memcmp(..., skb->data, ...), so a concurrent e100_netpoll() ->
e100_tx_clean() frees cb->skb (use-after-free) and wakes the TX queue.

During e100_up(), e100_load_ucode_wait() polls cb->status across
msleep(10); a concurrent e100_tx_clean() clears cb->status and aborts
e100_up().  Because callers like e100_set_ringparam() ignore that error,
IFF_UP stays set with NAPI disabled, hanging a later e100_down().

Removing e100_netpoll() so netpoll uses e100_poll() (which respects
napi_disable() and already calls e100_tx_clean(), skipping e100_rx_clean()
when budget =3D=3D 0), or bracketing e100_down()/e100_up() with
netpoll_poll_disable()/netpoll_poll_enable(), would fix these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-e100-cbs-u=
af-v2-0-0bc54dff5d0f@gmail.com?part=3D2
