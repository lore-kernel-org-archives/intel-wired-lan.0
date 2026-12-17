Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD73606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 01:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=D0LWT9AY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRblFP5h
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 01199820D4;
	Thu, 17 Dec 2026 01:31:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NcfAEy-ds9XZ; Thu, 17 Dec 2026 01:30:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B058A820CD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797471057;
	b=TSi1630rlMPTCq3eFBEChQthWt6CbSWqIwCBjw/qSufkE2p6PP3f35Ps+pOJ5tqd9rvN
	 I4ZHiXJtmbj52j7SwSlcljexE1DE/mcEZhalbeDgY3mBx/yYaqVTBCHO6JgMmvPmFV4td
	 WMSYR2VX9phbVEGXc/ODeAzXmVjr5SkKoJ3BPrFJR3PiH9Lea9QCl0rm3WhDsADg3jHWJ
	 9i30ue8fU2eIHWuL7AkTHWWNEpLRuC0eXGOfLD1j1SEB5FcB/xtNtjzLm4XVrpWVHVLJM
	 xy6W2+9Fm9zQlhPQOnUDguEuVcmiJIggRu3hq1J3LWUAQmdo+aiLETlFvY2nPkciW8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797471057;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=BSgrt/G4S7/1mjUD4V6cx5JD7sFFWb7e1KC+2yNHNlc=;
	b=Fxd4alGWYi/3qWS5IXklFUhogZ0PC90dRX5TJKRV9dNwSsu4vXX9TsFg0+DVR40rPh1P
	 Z2CL9xpFst8ZVVP7imCvLBA3XTbvaFtvMEkoGds0bJgnwihlmpf50jzaAstlKSTMH2MIE
	 moxF0mmVoegAqOPA//lIsRxADIirIxrh50fQaKuzg7cpUQ0KSlmR9lX6qrlsXfSpNkoOV
	 KgNS5g2Fj5hc9mM3V5ZVGb1Fi6KdxdDMy8Y9b2ySnCQepx5WtcAdTRO7OYiYow5uDrHxF
	 5S/NjmACnqiqbd1VM20SdjrAPLrviAqfuLj4DNxDRm2QCOmmxQi8E4Z26ZV2X6Yo7eQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797471057;
	bh=BSgrt/G4S7/1mjUD4V6cx5JD7sFFWb7e1KC+2yNHNlc=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=D0LWT9AYI+eOcfwy6M/fj607zh3tVw8il/hFZX41oikeSWiPxRvQD022ZdlFHkjX7
	 8O9tecjoZKq5UBsDh95+XRMFZKxRVd1gkGaGx7G+SZkJ65XMs6pVOx197KItaAwh6I
	 Q0MDbRLQUpUrq/NPPNLNIkhzqblMzqVaoIOTkcbXRZ8dZssFAQwQ5EOnziMAZ3ooq9
	 i7xNP7tEvzhgg2cMM0BpJXpC3HhZYUB4+bYJsFGtWkUCCfRt7q7vGz12emaAN2a2uc
	 CWNzTB6Tau8t9U85WuF1BiS1ZjSh2Rzr/UfGHHy2eZ57LHNyf8hoMLs89oKsujrtBO
	 UHcXSia/XNVZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B058A820CD;
	Thu, 17 Dec 2026 01:30:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BEE112FB
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:30:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 86CE1406BA
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:30:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cSzOotxq5J8e for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 01:30:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7A23640111
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dRblFP5h
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7A23640111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:30:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EAFC560546;
 Thu, 17 Dec 2026 01:30:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90EA81F01564;
 Thu, 17 Dec 2026 01:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797471053;
 bh=BSgrt/G4S7/1mjUD4V6cx5JD7sFFWb7e1KC+2yNHNlc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dRblFP5hD5I6VmmFhvAAmoWJY2UfGj9AKQ7fkkAsoA9HTXMKXGttYTS7PW4p2e3wS
 aOPdA9sHMsV4WCy6YE/Rq5GNJW4EWlwAXKfmhHWqaIOnLWJqBe6/+KGnZLRDQL0T2q
 LOZwr0zwGyQTUdUBHlrUwR1R/9xneRQ62YYaWpwrJzVbzm1nvWCr9ZX2DERCfGhIep
 y44SPY9gpOkdTSK8ltT1ZWvXqNuAfR+KFlCsSwLsmG94X8j17Zbglh+b6jpricT1/3
 ioAxUwNCQSmBumlCe1dr07aLkOo2Bgq8PuydnjrQSqGvQ2bV/koKEfw+iWXeQJL4lH
 KDPM0Vo42/IJQ==
Message-ID: <sashiko-outbox-274317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 3/6] ice: clean PTP initialization order
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261216-jk-e825-e830-timecounter-v6-3-0ec1a718cb8a@intel.com>
References: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
 <20261216-jk-e825-e830-timecounter-v6-3-0ec1a718cb8a@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 01:30:53 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: ice_ptp_release() non-READY path sets ICE_PTP_UNINIT too
  late
--

commit 5855ae91ba3da7b6bb5297447e12f28f42708bd1
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: clean PTP initialization order

This commit reorders ice_ptp_init() so the kworker, Tx timestamp tracker, a=
nd
port list entry are initialized before registering the PTP clock and queuing
periodic work, and updates ice_ptp_release() to tear them down in reverse
order.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ether=
net/intel/ice/ice_ptp.c
> index 73c4a58181415..e14a80552dac3 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c

[ ... ]

> @@ -3585,17 +3583,38 @@ void ice_ptp_release(struct ice_pf *pf)
>  		return;
> =20
>  	if (pf->ptp.state !=3D ICE_PTP_READY) {
> -		mutex_destroy(&pf->ptp.port.ps_lock);
> -		ice_ptp_cleanup_pf(pf);
>  		if (pf->ptp.clock) {
>  			ptp_clock_unregister(pf->ptp.clock);
>  			pf->ptp.clock =3D NULL;
>  		}
> +		ice_ptp_cleanup_pf(pf);
> +		ice_ptp_release_tx_tracker(pf, &pf->ptp.port.tx);
> +		if (pf->ptp.kworker) {
> +			kthread_cancel_delayed_work_sync(&pf->ptp.work);
> +			if (pf->hw.mac_type =3D=3D ICE_MAC_GENERIC)
> +				kthread_cancel_delayed_work_sync(&pf->ptp.port.ov_work);
> +			kthread_destroy_worker(pf->ptp.kworker);
> +			pf->ptp.kworker =3D NULL;
> +		}
> +		mutex_destroy(&pf->ptp.port.ps_lock);
> +
> +		pf->ptp.state =3D ICE_PTP_UNINIT;
>  		return;
>  	}
> =20
>  	pf->ptp.state =3D ICE_PTP_UNINIT;

[Severity: Medium]
Can leaving pf->ptp.state as ICE_PTP_RESETTING until the end of this branch
let a concurrent reset rebuild dereference the freed or NULL pf->ptp.kworke=
r?

ice_devlink_reinit_down() calls ice_unload() -> ice_ptp_release() before
ice_deinit_dev() stops ice_service_task.  Because ice_service_task() ->
ice_reset_subtask() -> ice_rebuild() runs without devl_lock(),
ice_ptp_rebuild() can run concurrently while teardown is in progress:

CPU0                                CPU1
ice_devlink_reinit_down()           ice_service_task()
  ice_unload()                        ice_reset_subtask()
    ice_ptp_release()                   ice_rebuild()
      /* state is RESETTING */            ice_ptp_rebuild()
      kthread_destroy_worker(...)           /* sees state !=3D UNINIT */
      pf->ptp.kworker =3D NULL                ptp->state =3D ICE_PTP_READY
                                          ice_ptp_queue_work()
                                            kthread_queue_delayed_work(...)
                                              <-- NULL pointer dereference
      pf->ptp.state =3D ICE_PTP_UNINIT

If ice_ptp_queue_work() runs before pf->ptp.kworker is cleared, this becomes
a use-after-free instead, and ice_ptp_rebuild_owner() can also touch the
released Tx timestamp tracker and destroyed ps_lock.

Setting pf->ptp.state =3D ICE_PTP_UNINIT at the start of the non-READY bran=
ch,
matching the ICE_PTP_READY path, would prevent ice_ptp_rebuild() from seeing
ICE_PTP_RESETTING once teardown begins.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-jk-e825-e8=
30-timecounter-v6-0-0ec1a718cb8a@intel.com?part=3D3
