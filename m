Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50816606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 23:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0RA0ADvA;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g0LPb2fu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C0EE60B34;
	Fri, 11 Dec 2026 23:50:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hWJ7j5ONqKG9; Fri, 11 Dec 2026 23:50:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BCB2460B71
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797033051;
	b=FQLDBbJzwCMTl+QwLQcAGlbX88zGZTQ8ruW6Xf073rfMnANLCbYpc48RFiDFYU3P8OGQ
	 azNKbxLHhesyBDPiYtsnkkUK/rRAO8pmrkBCjGoSzEEFU8cwmc1Lg1OC4DueVfwP4FpXj
	 ClQIWhnh8xjlDMKLDQNSYFaainLGCEF/V64xYD+81IBz3hzj6PV0zWZnuV9kBSJyyq3xS
	 fZwPla08dKLPhDlV7KUK+g1YToq9wtu+ZM3wf0W/EWnAqGHYkzJdX1w63n+fhBqf1WhLj
	 FCU2UMCR7308M/oLrFS+YIA70yk2sqbPIRhYh+7xDXSTu0fBdzC4bkK08WPML9sMBtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797033051;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
	b=MNt/qNP0VCPpReTjL6hE3nHoC2+6921B2MuGC07VJy/h2jdbXPzov2NI8M8vmxqr1zGX
	 kuWb+iR5YpRw/9B1jHhsRvC9tr+R0NI9O5k6f9YXF0WisxeTChLU+mDzB7H1pgoL575cN
	 nd2NSao+JIRFhbiTebRDpydlJvARAUMazDlpZFOwzHPDaw8qKO9zdU4el7/6mc2xN7L5l
	 bbCNTeCdrmsRKsQVwHjp8FXtBESqCOf0No+60muQdS08qRfaO6X5XuKW3siaCm9U8b/Cf
	 FE4C5GUJdNgMYhcxCZ8gmKAxhWLlQAv6Lm2a1pa+nz5mq/S9Chb4VodtP8MF7Xdvsig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797033051;
	bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0RA0ADvA7v8wGGa//EFo3Q0YYkX/SFeiSSWdzjwIQXhy+8dOQCkf8jlgZy2kTf46z
	 NiohZUq3dbkhcLKUIXk9JWZu4aPjamtrd8n4rqYPbKJ6hYTiu9ZIh2SyJF7G3yq1vW
	 AfsqV+FUQHHXVMSxf/+RbaVh2Nz5WSgVeSQy8na4sO1ZSm7Z9WOnVt32g2rOrInL3o
	 2HvVE6xV9H78or7Aq7HbXtG/lKg6fzr/vr6C/hqGdiNzVo20PWbWwfraziMzwpd/SH
	 u7nXxuXTrp7Vowiw84KculLogeUDaruEvch2YP52CJoAKs9m3PtyHyP++eggTpyha6
	 it30OJvB5vsHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BCB2460B71;
	Fri, 11 Dec 2026 23:50:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DF39A111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 23:50:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D0F5D4007C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 23:50:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kbY7K6d2r9Ux for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 23:50:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1816340149
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=jmoroni@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=g0LPb2fu
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1816340149
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 23:50:48 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-4932b13c4ccso869185fac.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797033048; x=1797637848; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
 b=g0LPb2fuGcH5s5PypOKKpwHzeie8vX+TeCQLLxdnCA/vnpev92ed3d/WxMP4im7Vt9
 lrhzzxSyEDMiBi/VROSCkFE15A3wjdjgaBb4B0ezzzGB4SilDCq118Yhm+ZEwv1LCkWe
 zCNWMZVQYhoRB2YV/P6PWk2hmMFGooa0UvV0EsJGohNe1msnPNMXu7kYNwaRTvJp4NCL
 SmqOi4ZxyTvheifRwMA9RL7nipUsuKyjJyjBD68qByVgHiXkHxU/ELRBUaLE8j8QIHUX
 YZiy+fJLaYsb1k30MPW43UCOjtXZed6W0TqgwgK+FZVdo12+dWsBKFRSi9FPV9TIDIfN
 SHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797033048; x=1797637848;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
 b=2y5aL0KBJSmknqSy6p9WuCeVx9bdykACk3CmYEVFF1asXw73v0h1hD8PBMZZUkVL8b
 x4TOz6cZlha+A9BqJwedveZme46WVsFrj/AuVAu+3ESrYzjY34t/I7SMHW4A1v53p7Sn
 /sLVJio2RmP0PvBq83dhPfRx7za2BCVNHV4RW3JUdssBaMhZSwBKJYuNsbxBMvfEvHEM
 7LzZVZ52Fqper0CXsX6a2rJSXiWZ/PnX2IhRfHtZzD0XyTRtoH7qR7Gs+OZJXJpaCZHx
 TlfsbthLTgShzoVwiekPYlw+9nIjD4RQphPSC4O2hTN1K7dgn9gspO5tu+8B1F6FlXdI
 wz0w==
X-Gm-Message-State: AB4q+uFSknmLRwn8cl7djnkcSxTpKr48s4Ns8bsvQsDVCaadWeVNCH2t
 ViDPkDuUmyt7H3j9Pg0wnpI4EEKL9zdDGIRLwmaGUKmS1ZS5cHVkoK0fvnRBDCZjXf4NFAm7cA2
 oVTTejfYN2vcSnY/zId8vhs6Dpxl68Ta8wnC41Zdm
X-Gm-Gg: AZFdTZez+OEqsq33nl5l+3sxisdneDlqwDXUkmC8q40XyF2nT1kiwo3UcYA7gvii57J
 WxSYXhNeq0xOzGY2v+6nseFxXeN7N55L3THcxjeqHY4FXL/6iOX8zYDPkJvtSNuUEn4FHrXxMnl
 wwl2WZC8KcC8q+3jPyvU/uiob1EVHFVejFJw0lG3uUnQaZQpVYEp/B+K8Y6doroK2N3UuHwQDH1
 zPFIeztqv2UPksh/JjDQIelfVnVLxP0scuBGA6A+ImgO549b3mbbZbKajXJSZoJOYkvI2pOrUdM
 YGiY6WVPgDHf80rvYC6/Af/RvoHI/PDEECu48naNd4dlgJcO+wFOeIeOvvwjBhaXtdWosff5uJw
 7Uo6YQQl7tYMmPer+96UV7pzBCyQwD0WffGBzR0CscBljrednVA/fxH1mEENmYClqJqBkikwX+5
 xV1+Iixbt05JwampN839zQ1qbPWoM=
X-Received: by 2002:a05:6870:8086:b0:491:8695:3323 with SMTP id
 586e51a60fabf-4fac48356efmr3996960fac.24.1797033047272; Fri, 11 Dec 2026
 15:50:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com>
 <20261209030522.1257086-4-jmoroni@google.com>
 <sashiko-outbox-260022@kernel.org>
In-Reply-To: <sashiko-outbox-260022@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Fri, 11 Dec 2026 18:50:35 -0500
X-Gm-Features: Aa3M54pHuZNjmXt_PrHY_2ZjtevCRtgWstWmH3OswFwObRHPb5e-SsL1i9-4_Fo
Message-ID: <CAHYDg1TNre0COY1cGvyo5f0TN4U8ZUSfoCcEz+z=kmgiDd1rRw@mail.gmail.com>
Subject: Re: [PATCH iwl-net 3/3] RDMA/irdma: Wait for the reset when a dma-buf
 revoke fails
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: High]
> Can irdma_wait_hw_reset() deadlock for the 30-second timeout during
> idpf_remove() or idpf_shutdown()?

True, this is the same issue as the remove/shutdown finding on the previous
patch, just reached through a revoke. It requires a dmabuf MR dereg to fail
(e.g. device error) at the same time idpf is unloaded.

The WARN_REMOVE event in v2 will fix this as well. It will be sent before
idpf_vc_core_deinit(), so a revoke that fails during the removal no longer
waits, but the reset is still technically not confirmed so the pages are still
released like before.

> [Severity: Medium]
> Can ignoring the false return from irdma_wait_hw_reset() still allow
> DMA-after-free when a reset is not confirmed?

The revoke callback cannot fail and has to return in bounded time, so
if the reset cannot be confirmed, the pages are released as they were
before this patch. That needs a failed deregistration (e.g. device error)
_and_ one of:

- The device never completes its reset. The timeout is intentionally longer
  than idpf waits for a reset and it completes reset_comp so that each
  subsequent destroy doesn't need to wait.
- irdma is manually unloaded while a revoke is waiting. In v2, if idpf has
  already started the reset, the revoke will keep waiting until the timeout (by
  which time the reset has probably completed). If idpf has not started it, then
  it cannot start until removal is done, so waiting would only add a delay and
  ig3rdma_core_remove() still ends the wait.

I will document in v2.

Thanks,
Jake
