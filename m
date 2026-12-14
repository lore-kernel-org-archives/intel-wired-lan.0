Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82352606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 22:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jF/8Z+TA;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aEYttPL7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E2C680D47;
	Mon, 14 Dec 2026 22:56:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nT5Ppi5xS6Xh; Mon, 14 Dec 2026 22:56:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B60880DC5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797288976;
	b=IFpdty0KuszUp8cdzhUBLCJHbxA+gGt/h0XFWOh32lh0QzcwqXX6Br+FSek2ZXVdzk5a
	 WtGxKGWOQMUnzFCipWpqkz5/tOgEimulWRoYcF0DHPQQufKILpiwe7VLCSb4Nc9AayxwW
	 3+GCcrVfVuQc6dhmvAoac6ctSLLAN32UxOtNa5p2HMq4HwYDZT+XRIntk4BODPbAUoEYC
	 srTPgj8zIb0Vrmt4ZhxL5qjQ1ZsgWreDabx2inOECLEbZRagIwZ5H7pv1iTPtSJ52UvG4
	 CBloGpUSamKb1qlvJgeUqYsovB2w+5EP0T5Ao1az5nSjnIzCwx2q35lM0E51l+5p4IQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797288976;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
	b=nWO5jwphluy/EgAqTS4+ca0SdFY+1v1WKXgNc5lkh9KVFIejKF4qzokw8+YM1odPyCqs
	 qSenR7Au3xzLYG5olvpChBESCvcQvtk6DEmYqMEP6xGNhMv1sHDN6+7U9uGnjun/kGQ79
	 6+Hz2mLJhC1bbaukhrShnjdchhL+2cNJ43v0bx4wn3vxpUxGhRcU6uztiPX2ZwkbTWsZj
	 0j6PLQwuShRUZu20Bo5Kf3f3mUDrne+78xbdAoulvoloR0fjIiitzn+0cvzdyMytmqc5D
	 qtw51cNvg/KE7CUjy2o+XGCzr+l3qlKZBG1qw4RPLUOn5Jk3l3ceTlGiWJHPAZ0eFog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797288976;
	bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jF/8Z+TAlZWEv8ksnAWHVRJnasjw7S1MMKAwi+OeAzGyyZBpa1ccE7WZOIq2xkGAL
	 YIp3y7nTpRDGwvwGWSLpCQ+7UNNTWPh0p8wSWsWT/8oDru/2lhOVKGzUCoKTAd+WyM
	 MSlwfiWpaVi7bFQemzDT4BlgNmqAoZD+/nGX000FrQKycow4kI4imb1tYJrLVyx771
	 pPdYJuqhgArcU8ptSpW7QHX0C4/AQKH/WRf2uXp+u6N4tNEdttOh0t0CdXp62LIVxG
	 n1kWPYVJKyZR6zwent0B/F2xRUhYyRPfmdXesJIn7qD9aOc3f7jMzp193YQ91NMCP4
	 vW8kqBt1FhsQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B60880DC5;
	Mon, 14 Dec 2026 22:56:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E0F6D3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 22:56:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B1DA400E9
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 22:56:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w4cFw3WcYhwU for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 22:56:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A5A5440068
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22d; helo=mail-oi1-x22d.google.com;
 envelope-from=jmoroni@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=aEYttPL7
Received: from mail-oi1-x22d.google.com (mail-oi1-x22d.google.com
 [IPv6:2607:f8b0:4864:20::22d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A5A5440068
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 22:56:14 +0000 (UTC)
Received: by mail-oi1-x22d.google.com with SMTP id
 5614622812f47-57f86354295so46259b6e.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797288973; x=1797893773; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
 b=aEYttPL7RIJBg6fEnHe9fj8H/FPXH6tq/Be3QFgE33CC7rsh5uDpwaCwD1WRf3Dkhb
 FpDNDdFxZ2lFDpHZXLmcggdQimKiG8NODa6BfAY2RrWnXRBzWQuvKOHonJ+ZHQeHW1mU
 9uuq99wcizrIay/O4MXlfz5vFaQBGF758pliCUmPZbM80eZuB4yqJA7JH/0w1ZEefv4a
 p8b7TId6wc08ugASX2II5/7bLQ70idktwy6U7BcBj/nCRt5vcQy4Oul+SDkAftR4vNYh
 +kBlTgu+943WaXbTfT9yuUKq979Ery67ftMCrgR6EhzgA2JZUBJNRa8LY53DZMDUnWl4
 CiOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797288973; x=1797893773;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
 b=Iy2tEzv/+RlpNo9viKUe/ZBD4MaQDuuEynb2lXszprbDZ6CaiI2EjVUcEQG2z0Xgsz
 hIaXBvHFdRGcfjx8eCZySpshSbKQQlq79GFISNfwQC9uVHOPS8EBFwtVUPH6ogQD56Py
 2E5JaL7BiMFvbhG7f+khFavWBYRtqUd6Hzw7eNBP44XQZPIcjZ8zbHtY/sxz5j9Vj02E
 Sw14iSym1owRt51h9U1LqE/JAU8AljPUbzJKcMaYSUsXAOlGaPa1sjR8oRUXVahre6f8
 0DVA0cbdHpI6Wse377XOD7QGWxG/eh/iYFwQWqjpE2dGYuZjFtBEkh8HBu+nhmrClLxy
 C+2Q==
X-Gm-Message-State: APuU4Z9L2GADxJWvkvGAAdZGshe72uCV7wzUHtO0Ci9iqe4nBlEZ9pBj
 xyqTMrslfhkJa/xCaAGJfj2dUb3Bndd5LYuBzz3XCgbfxigBv+9k58b5yKfJEdvLS/I8GTdYY90
 1JBpsQueuQNY/s5iK+s1ihK4cvsz92iwhBD6zyRcCUfQkOWQSjiXCiA3syD0=
X-Gm-Gg: AZFdTZdCY9CYWEJnxctJ2+m2lkAH+tjRwDs8uWMeQ6/2RU5s8vO0uAmSiD5IniLZ8EB
 SlTrpZ7bVEkhvTjRhimLaa//6wNjrRp1B6EQEonZ9bJ2LZQDe5YR9O1Rh5XQpFOKAsVskK+xdDY
 S02f8alSUz/+5GqcM+eVGHOhXXt/3neCeUWLmduOqNr7sTHusuzwv209QAANkUvzvUrt4qbvDFL
 wqn8WRVoUHhDoLO6EmE9XhB8U4eALLX+KfZTo7DhD7+3bXmpvDvR0oL34Ij6PQYUGHiMo+JR88y
 qfdfa5mmxoI2l+k+ILrXud4Rm8NcXROLpNSpCEErVmHRpgVC26MLGMhLnAxbMIBHhgKMg+ufrUT
 Diko4Ri3oIat6gFjxiitn/OzjR0mCjpcJOyQWhj5gs1ISKEzwUReOFhQ5rJQJ80NRWL20tMFnpR
 F3hnClaYUua0wRpF9d8B0WKFrfsvVE
X-Received: by 2002:a05:6808:151e:b0:4f9:6348:cd3b with SMTP id
 5614622812f47-580405d6871mr286171b6e.41.1797288972657; Mon, 14 Dec 2026
 14:56:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com>
 <20261212022755.747945-3-jmoroni@google.com>
 <sashiko-outbox-266219@kernel.org>
In-Reply-To: <sashiko-outbox-266219@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 14 Dec 2026 17:56:01 -0500
X-Gm-Features: Aa3M54pJ8YDrZIQrFE-VDBEelo2PoD6MwL6jpGpadXYXXdpfophpsBI5BP7Dtqk
Message-ID: <CAHYDg1T6_t7U2p4h9B2=bM1YLqK5otJL_oPJq9nZ+-NPN8JOMQ@mail.gmail.com>
Subject: Re: [PATCH iwl-net v2 2/3] RDMA/irdma: Wait for reset completion
 before releasing memory
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Medium]
> Can leaving rf->reset_comp incomplete here invert
> device_lock(&aux_dev->dev) against IIDC_RDMA_EVENT_AFTER_RESET?

Yes. This is the same case as the device_lock finding on patch 1 and is
intentional (see my reply there). It needs a manual unbind/unload of
irdma during the reset window. After the timeout the dereg fails as it
does today; the series trades an immediate failure for a bounded wait so
that memory is not released while the reset is still in flight.

Thanks,
Jake

On Sat, Dec 12, 2026 at 9:28=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] RDMA/irdma: device_lock inversion with AFTER_RESET in
>   ig3rdma_core_remove()
> --
>
> commit 3f4abd2dcd2706903520cc24e4e9db63663ee0bb
> Author: Jacob Moroni <jmoroni@google.com>
>
> RDMA/irdma: Wait for reset completion before releasing memory
>
> When a destroy CQP command fails due to a pending reset on idpf, this
> commit waits up to 30 seconds for IIDC_RDMA_EVENT_AFTER_RESET before
> returning success, and completes the wait early on WARN_REMOVE or during
> core removal when no reset has started.
>
> > diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infinib=
and/hw/irdma/ig3rdma_if.c
> > index b3e49e5bef104..e7a88e0c135bb 100644
> > --- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
> > +++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c
>
> [ ... ]
>
> > @@ -211,6 +225,12 @@ static void ig3rdma_core_remove(struct auxiliary_d=
evice *aux_dev)
> >       struct iidc_rdma_core_dev_info *cdev_info =3D idc_adev->cdev_info=
;
> >       struct irdma_pci_f *rf =3D auxiliary_get_drvdata(aux_dev);
> >
> > +     /* Reset events cannot be delivered during core removal. If idpf =
has
> > +      * not started a reset, it cannot start one until removal is done=
, so
> > +      * stop waiting. Otherwise, let the destroys wait for the timeout=
.
> > +      */
> > +     if (!rf->hw_reset_started)
> > +             complete_all(&rf->reset_comp);
> >       idpf_idc_vport_dev_ctrl(cdev_info, false);
> >       irdma_ctrl_deinit_hw(rf);
> >       ig3rdma_decfg_rf(rf);
>
> [Severity: Medium]
> Can leaving rf->reset_comp incomplete here invert
> device_lock(&aux_dev->dev) against IIDC_RDMA_EVENT_AFTER_RESET?
>
> During an idpf hard reset, idpf_init_hard_reset() delivers WARN_RESET and
> polls for reset completion while holding adapter->vport_ctrl_lock.  If
> rmmod irdma or sysfs unbind enters ig3rdma_core_remove() in that window,
> it holds device_lock(&aux_dev->dev) while waiting for AFTER_RESET:
>
> CPU0 (rmmod / unbind)             CPU1 (idpf_init_hard_reset)
> ---------------------             ---------------------------
>                                   mutex_lock(&adapter->vport_ctrl_lock)
>                                   idpf_idc_issue_reset_event(WARN_RESET)
>                                     rf->reset =3D true
>                                     rf->hw_reset_started =3D true
> device_lock(&aux_dev->dev)
> ig3rdma_core_remove()
>   idpf_idc_vport_dev_ctrl(false)
>     ...
>     irdma_dereg_mr()
>       irdma_wait_hw_reset()
>         wait_for_completion_timeout(&rf->reset_comp, ...)
>                                   idpf_idc_issue_reset_event(AFTER_RESET)
>                                     device_lock(&aux_dev->dev)
>                                       <-- blocked until 30s timeout
>
> Both driver removal and idpf LAN recovery stall for 30 seconds with
> adapter->vport_ctrl_lock held and LAN netdevs detached.
>
> When irdma_wait_hw_reset() times out, rf->hw_reset_done is still false
> even though the reset already completed.  irdma_dereg_mr() then returns
> -EBUSY, triggering WARN_ON(!list_empty(&ufile->uobjects)) in
> uverbs_destroy_ufile_hw() and leaking the pinned user MR pages.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212022755.74=
7945-1-jmoroni@google.com?part=3D2
