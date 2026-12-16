Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D887606A324
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 09:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=KWo08q0G;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E6ldD+sk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F403540EF4;
	Wed, 16 Dec 2026 09:41:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 66IGIgjt02Rl; Wed, 16 Dec 2026 09:41:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1336040EE9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797414113;
	b=c2HEVzL05GsrZcMP0FCg1t0t2DlioXmw50DgCgC7PUpjFhIqWKbUHFGmB08p5WLNZY1q
	 n7R0P2FZYwOehei+GxRivXN7KuSKKueXhgeej5K7ORqoUQCyecoK4j0Lnf6QSCIF79BaC
	 Wdmq5N7GRuZG2h5GA0no7MsBCpiKVBRPN/TLJeWdGtjEAeCXmfEnfPopgAanv279k7zYl
	 AUkNLtA7PlE1cWm4C/d/MzSW/3q1/afGO2W3PoA/oo4ShEhI13CejCh096d59dcigpx5g
	 OjeQog3iGf5suV6Bc0uiWM9eucdvzFEtJ64Ri46u9nl7fEnXRVBcRoIroBxyw3+ZieA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797414113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qTGZ0D0B90Y1Molfw0UtgfD+GhF9NaM30adcdOhHy/A=;
	b=lSaA9tvXp9E7oQ17QjbjjEtsnaB/zHojbeOIFxtdENv8alJibKl5Rwmqi5n/UoQAHh6+
	 ZVPNhEJQotBO9ngIQJ1IjPIVLo9L9xAaJhPKIEFTCT/mF0yO4+pSpHRlkV/yrfy0HTV1r
	 J6YEmlXs2A6r/LJ+670c8arNyIRQoqAgWsfxFjvGMBL6z8Bpr0T8cib9XFRsaIeju+God
	 R9LCD/0ZkSAKSoxu6PpxVi5/Idl1LdudE+ItrTmiwmpew1kWOI9MpW5V+/W1yA+xcNtT8
	 zaMRNzAawF18Rr0XhT73g1JdzsEeGz7yrJbhwAqrLeUU+aJ2PaJXBaTlWAkDB2hqb9Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797414113;
	bh=qTGZ0D0B90Y1Molfw0UtgfD+GhF9NaM30adcdOhHy/A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KWo08q0GUgpd7ETVk3/BBFGpk1wlTAKdnXDFhHNXaVhY5hOBaxMmuOd27JQzuC8wU
	 Od7awRYvRUxTWfsOqmr4KOhfMk4Tx7dI8kw4DDM3a/K8hCIse7lNMK5rf2gQLmQ38n
	 i0IQCiOxQ0tb8SdquU/cSUyCQn+7r7VuiJLyVLDDCSmpCwqCrle84aKqonshq8Vw+F
	 +ptwEb9vZPXEZ8RG7T2sPEu0W64jfxbcMr9LMShlq3oMVVGOxelm+M/qxWkadTHuGj
	 A6haDhbJR9GmLMjDD0apu2WJT1zulojtR8kTUlGHWIYm2ch3YIX/uRAEhPf7mlukTY
	 MXrobCjOEEmtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1336040EE9;
	Wed, 16 Dec 2026 09:41:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7660C111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:41:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7465860B18
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:41:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P42mcpN8nefo for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 09:41:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D504C60AEA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com;
 envelope-from=stani@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=E6ldD+sk
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D504C60AEA
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:41:48 +0000 (UTC)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f048bc09d7so41855ad.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797414108; x=1798018908; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qTGZ0D0B90Y1Molfw0UtgfD+GhF9NaM30adcdOhHy/A=;
 b=E6ldD+skSuknrmCZBADET2cFnIPZPtbVPdAYeD48mFixPf5VsILhAHTVt4B1CXPZ5K
 GnZ1r8x0d/4yhXk3XB1yiodK0FH8VLk1/4Ww4aOLHoMfinRd9+bskEhh6cXWidu7wsJK
 KGfZ1aCok6oHGftWZMe0iaFTeUgk2Tmep2A3AtZlUlDUksQvbkG/kbDncxZt64bFkCXA
 KJJYKuz2zhMqVrZA0FCpCwddRNaAjct7eMXjNINR5vXDqY58sOFzION7IhrG8Ztjjw6f
 NGOxJl+CadBI7my4cL0vJjrvyMkxBAtNhR2f+QXKZSKU98051w8rRO/DeaL+BpHXPBRo
 YAHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414108; x=1798018908;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qTGZ0D0B90Y1Molfw0UtgfD+GhF9NaM30adcdOhHy/A=;
 b=XTxmotXM0DAIxbZoiqBvdM80QjnYCDLMPWt+IKQJo9YZnKG1KCRhVzephVzfnZYaT7
 MVEJSwp5m8s9Rl0XL5g172JYDZtFW8SxtCtaoGKPpnxVPnrbkBOOQo+D9Ow+dQw39U8S
 d/L2BORrl4FDK6NNN1Jusm6idvaQGeQ+zxK8UPeN29VEU0MvTcrZOgHk3SL2skwd3KSL
 YZy4KvbyYD3Ttx80DPO7WCGkKNVkZ+LY1zsEjJLYnRyPS539MvcUY5aRt6w538+GoYx3
 TyufPBqIhT/116jkyRnkNjP0IqG+mAIg+znL0PynhW7vHBm2Jnb6oIm8y3qnR9/2cQ6L
 vZqQ==
X-Gm-Message-State: AB4q+uGV/LWsKeUXv+YhrvlOidjfx+Np037aPPobLMyEhsUx406Pxz7x
 Qxb1/Km8+Ee+qczdtPrHyV7l/X8odwON4rnTSx1mdgUqldvbvzYHRqI4UH9lFEjUBS3OebXmew+
 EflgzzuD0sSk6L4XSLP1rpNBa69un2sxmHMofbmWt
X-Gm-Gg: AZFdTZcG1oTcdt1EqjVxdQkKAr1gzp5WlzGMmI24AuDwzem21dw4kpjuNNmhQh2FapA
 AM8EpunRiyuikB8pWzX4422LWVMhZJdjmCJAXyO17TVln53Issu4Aj8XU7yWvA+YsN8abHN1b4/
 AAykftESDWmq2pXYxw1qzyEZ+153PU+c6UFJnVCUuDAO3qlHNuhlOMj89FIJAyInvtp2qRM9q0T
 VPYx2PR1e17Tbn//47F3p35OPnJnREe4zylCY84IkIHiM0z/GsebstoasaRzvnatB7njrtoLKjH
 pSj0iTtbwEWMqLjUQYejibV0DQqtl/HrBprYucpBigU52gyvdk555t+AOqZc+i/JFqekluTOAoa
 2+RsDHA2x7iiWph7AGRZsyTaTTnWzcyyO4lc/w4+r/LDDFgDK2jHfVaVgYev+ytYeaSGS49ay/y
 592z+PmqmSfaEWSBmFmQ==
X-Received: by 2002:a17:903:26c3:b0:2f1:b898:8833 with SMTP id
 d9443c01a7336-2f5207c6995mr2408895ad.35.1797414107810; Wed, 16 Dec 2026
 01:41:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com>
 <20261117145522.1910636-9-stani@google.com>
 <sashiko-outbox-221486@kernel.org>
In-Reply-To: <sashiko-outbox-221486@kernel.org>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:41:36 -0500
X-Gm-Features: Aa3M54oAsE8yl8hdZQkt-B8vSGV6ntFOz8AHBt7G-3R1rJgkbPO51xG-NVZrrJU
Message-ID: <CAMGmCKer+0Gw5FWDp4EnhkEN9M-vqGQeE3shx2txcmx1imF8nQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 08/15] idpf: psp: add support for psp rx key
 allocation
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 4:29 PM UTC, sashiko-bot@kernel.org wrote:
> Can idpf_psp_rx_spi_alloc() race with a hard reset and trigger a
> use-after-free or NULL pointer dereference on the default mailbox queues?

No: the PSP core only calls the PSP device ops while the PSP device is
registered, and on a hard reset the patch that registers the device
(part 2, not posted yet) unregisters it before idpf_vc_core_deinit() and
idpf_deinit_dflt_mbx() tear down the mailbox. psp_dev_unregister() takes
psd->lock, which the core holds while it calls an op, so it waits for an
op in progress, and no op is called after it. That ordering is also why
the ops don't check idpf_is_psp_ena(): the device is only registered
once PSP was negotiated, and is unregistered before the next
negotiation. v2 will document this in idpf_psp_unregister().

> This isn't a bug, but vports are freed and reallocated via
> idpf_vport_alloc() during a hard reset rather than a soft reset

Right, the comment will be fixed in v2.

> This problem wasn't introduced by this patch, but does idpf_vport_alloc()
> leak vport->tx_tstamp_caps [1] if RSS initialization fails before
> adapter->vports[idx] is assigned?

That one is independent of this series, I'll look at it separately.

Stan
