Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CCF606A333
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IhEBIUgF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bl7/fJWS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A595E60EE6;
	Thu, 17 Dec 2026 10:24:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RfbWDfGMwufZ; Thu, 17 Dec 2026 10:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BDB0760EE9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503048;
	b=YjTSpZ+3wB8bVlARahRNWznDt7P0YuKIjbPQIH11iWRqXLD2qdgRsZPDbpA6PjxGadR3
	 W8A0bR/cxch+TJEWI4QOu7n7M+EKdULchG00YV6Qxp6GKYGjr57Tn+L4pZEjzytc1bsge
	 DOETdhqWxuJa9HZYSnJmJkf2kYbs/rWQOzuuM2LTLBTVOny7YQr5PIOzU1XsjPu0kGNZ2
	 dCWCXha0tniuxpVjXHKSJ/3QXJwmdeaJbgQdXxDATt/CGTd9yF/4jD++yQvMv8YumHpiu
	 owMq+Hp5/gx82NOyLt1TYdfkwf30c8/0/UsnUUjF0Nv/NW280+/NiVX5VVaIEtPoUvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503048;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=iTktlJswPs0RuVHLj8C8ZlvT2+j01OUFp6UBav/ydJM=;
	b=NIBjZCH9sT9Q+q01DSJJ2XljIFctVZ46JXXfGf/GKhvFwrqKReWLTZMuTJ7pQfrIcd04
	 NIntW5Ye8AEyA1bCFi7eIvHZyM+ZpBs6GDssID1OEucwgwab32Z1Z/Vd0lz0bjW6d1g4l
	 bcygMP9I6D7n5q6q7M0Ey2supMjEfNKDzuaqWq3y5sKyMPciV3LxN+fveXifaxbCi8/TE
	 wybimcuIpegwx1Vkvu2AOb6VQWMloQvAjd+iHZvNLKPTKzcBW19eAgq6jzMF4B6qqcUCA
	 vdKCI6BxRUPPp07IJsoEc1fUv0nlc1WiWCnmgMZ/fXjQcZ/AC+5ktPWPfdyyHk7Snzw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bl7/fJWS";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797503048;
	bh=iTktlJswPs0RuVHLj8C8ZlvT2+j01OUFp6UBav/ydJM=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=IhEBIUgFtQJ+K0rt8FtJSKYkVRo7MsGSVhvkh6UHE02KxzN2R0h0IdA2hTKBno2BE
	 AYaPYSEgVyol6XOKaPXTLmsPl+S77qscQrCPf+gRvtbceoONYaMRTqVipJ3VXK85gE
	 M86UUpwGJoCzKKRoM0SERJF4MkRwooIJ+i4LHsGhv0LXphMk91Ki4EKhhG1w+1DSWJ
	 WOfoFf/xGiI4O7KvzBXJE+DXFPhQkZz/bqt0Cl6Gy4gPcADKZuKP3KbnQoDZj1Gfjl
	 lRumcKALj7gG7FpsqenKtEeAQOGXTF/H5h7sDn8lwgYCviGZF/R0trhrNzGcWgVFY3
	 +pB3KNrGBPC/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDB0760EE9;
	Thu, 17 Dec 2026 10:24:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 13AC1111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 118F460EE9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8OF2QXsNh3qV for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:24:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B830860AE3
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bl7/fJWS
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B830860AE3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1DCAA41A07;
 Thu, 17 Dec 2026 10:24:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF46F1F00936;
 Thu, 17 Dec 2026 10:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503041;
 bh=iTktlJswPs0RuVHLj8C8ZlvT2+j01OUFp6UBav/ydJM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bl7/fJWS1+xDs7HMrrEi75ikTQy9Prt2NdKwsAw9ElvfBbxf47CKa3h6sFh78T1IG
 jUCidlbeCFO+P/0dwMcdsL26tyrb1xWiT/z1K2Ry3owi8TGx2l87pLGGRgM5y2Lzb+
 JrRegizktJouMxQPj8OwSCVVsRwqeqI5WNdKsY5MkqPkE+aiWzR1zBEWGt/59qqitG
 IkRcaCUO7sDJ5UeFcEFg3RWsxNqijZ3jzDp8OeNmYyf8EdQQUgihfM877eqtJNqKfW
 W8AS3bF3pHIU7mMfGH9N9sD8p/+o6oTCxua1BRIG6+WROgABwfHI/0U3Z+RDP0jagH
 d1RFro7EPYbLQ==
Message-ID: <sashiko-outbox-275031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2 13/14] idpf: psp: add support for psp tx key
 insertion
To: "Stan Iliev" <stani@google.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261216102331.1525250-14-stani@google.com>
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-14-stani@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:24:00 +0000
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
- [High] idpf: spin_unlock_bh() in idpf_psp_insert_keys_cb() runs
  softirqs under xn_lock
- [Medium] idpf: arming insert_timer before xn->timestamp can miss
  timeout
- [Low] idpf: idpf_psp_insert_keys_cb() unconditionally queues psp->work
--

commit a28d9c947aa732942649908e0f20ff01ae77a34c
Author: Stan Iliev <stani@google.com>

idpf: psp: add support for psp tx key insertion

This commit adds asynchronous TX key insertion for PSP offload, including
the virtchnl2 request structures, the per-adapter insert queue,
idpf_send_insert_psp_keys(), and its response callback
idpf_psp_insert_keys_cb().

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> index d0b2727e4153e..846d5047cbfc1 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> @@ -555,6 +555,83 @@ bool idpf_send_delete_psp_keys(struct idpf_adapter *=
adapter)
[ ... ]
> +static void idpf_psp_insert_keys_cb(void *ctx, struct kvec *buff, int st=
atus)
> +{
[ ... ]
> +	spin_lock_bh(&psp->insert_lock);
> +	if (psp->insert_req =3D=3D req) {
> +		/* Under insert_lock: the PSP work arms the timer for the next
> +		 * request once insert_req is clear
> +		 */
> +		timer_delete(&psp->insert_timer);
> +		psp->insert_req =3D NULL;
> +	}
> +	spin_unlock_bh(&psp->insert_lock);
> +
> +	for (i =3D 0; i < req->num_keys; i++) {
> +		struct idpf_psp_tx_key *key =3D req->keys[i];
> +		u32 saidx =3D IDPF_PSP_IDX_NONE;
> +
> +		if (i < num_sa_indexes)
> +			saidx =3D le32_to_cpu(resp->sa_indexes[i]);
> +
> +		if (idpf_psp_saidx_ok(adapter, saidx)) {
> +			idpf_psp_tx_key_inserted(adapter, key, saidx);
> +		} else {
> +			if (i < num_sa_indexes)
> +				net_warn_ratelimited("%s: invalid SA index %u\n",
> +						     __func__, saidx);
> +			idpf_psp_tx_key_failed(adapter, key);
> +		}

[Severity: High]
Can calling spin_unlock_bh() here run softirqs while libie holds
xn->xn_lock and cause an ABBA deadlock?

libie_ctlq_xn_process_recv() and libie_xn_check_async_timeout() invoke
resp_cb() from idpf_mbx_task() while holding plain spin_lock(&xn->xn_lock)
with softirqs enabled.  Because spin_lock() does not raise the softirq
count, spin_unlock_bh() on psp->insert_lock (as well as inside
idpf_psp_tx_key_inserted() and idpf_psp_tx_key_failed()) runs pending
softirqs via do_softirq() while xn->xn_lock is still held:

CPU0                                CPU1
----                                ----
lock(&xn->xn_lock)
  spin_unlock_bh(&psp->insert_lock)
    do_softirq()
                                    lock(&dev->addr_list_lock)
lock(&dev->addr_list_lock)
                                    lock(&xn->xn_lock)

 *** DEADLOCK ***

CPU0: idpf_mbx_task() -> libie_ctlq_xn_process_recv()
      -> idpf_psp_insert_keys_cb()
CPU1: netif_addr_lock_bh() -> idpf_set_rx_mode() -> idpf_set_promiscuous()
      -> libie_ctlq_xn_send()

[ ... ]

> +	/* Send the next request */
> +	idpf_queue_psp_work(adapter);
> +}

[Severity: Low]
Does this unconditionally wake adapter->psp.wq even when psp->ins_queued
is zero?

Because idpf_queue_psp_work() calls mod_delayed_work() with zero delay,
every quiescent insert completion schedules an unnecessary worker pass and
cancels any pending IDPF_PSP_RETRY_MSEC backoff scheduled by
idpf_retry_psp_work() for a failed deletion.

Checking psp->ins_queued under psp->insert_lock when clearing
psp->insert_req and queuing psp->work only when more keys are pending
matches idpf_send_delete_psp_keys().

[ ... ]

> @@ -596,6 +673,123 @@ static void idpf_psp_insert_late(struct idpf_adapte=
r *adapter,
[ ... ]
> +void idpf_send_insert_psp_keys(struct idpf_adapter *adapter)
> +{
[ ... ]
> +	/* The request can complete as soon as it is sent */
> +	xn_params.send_ctx =3D req;
> +	idpf_psp_insert_timer_arm(adapter, xn_params.timeout_ms);
> +	err =3D idpf_send_mb_msg_kfree(adapter, &xn_params, key_req, buf_size);
> +	if (err) {
> +		/* libie only calls the response callback of sent requests */
> +		timer_delete(&psp->insert_timer);
> +		net_warn_ratelimited("%s: request not sent: %d\n", __func__,
> +				     err);
> +		idpf_psp_insert_requeue(adapter, req);
> +	}
> +}

[Severity: Medium]
Can arming psp->insert_timer before idpf_send_mb_msg_kfree() cause a lost
insert reply to miss its timeout?

idpf_send_insert_psp_keys() runs in preemptible workqueue context, while
libie_ctlq_xn_send() only records xn->timestamp =3D ktime_get() later inside
idpf_send_mb_msg_kfree().  If this thread is delayed by at least
IDPF_PSP_INSERT_TIMER_SLACK_MSEC (1000 ms) in between, the one-shot timer
fires before ktime_ms_delta(ktime_get(), xn->timestamp) reaches
xn->timeout_ms:

idpf_psp_work (kworker)             insert_timer / idpf_mbx_task
idpf_psp_insert_timer_arm()
  /* delayed >=3D 1000 ms */
idpf_send_mb_msg_kfree()
  libie_ctlq_xn_send()
    xn->timestamp =3D ktime_get()
                                    idpf_psp_insert_timeout()
                                      queue_delayed_work(... mbx_task, 0)
                                    libie_xn_check_async_timeout()
                                      timeout_ms < xn->timeout_ms <-- skipp=
ed

In mailbox interrupt mode (IDPF_MB_INTR_MODE), idpf_mbx_task() does not
re-queue itself and idpf_psp_insert_timeout() does not re-arm the timer,
so psp->insert_req stays non-NULL and stalls further PSP TX key insertions
until an unrelated mailbox interrupt or reset.

Arming psp->insert_timer under psp->insert_lock after
idpf_send_mb_msg_kfree() returns 0 (if psp->insert_req =3D=3D req) ensures =
the
timer expires after xn->timestamp and uses the capped xn_params.timeout_ms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102331.1525=
250-1-stani@google.com?part=3D13
