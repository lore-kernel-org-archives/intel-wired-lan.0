Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570F4606A332
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 22:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qXfLU7NY;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qdu0bGBl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 335E560A94;
	Mon, 14 Dec 2026 22:55:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xIx8XNZMvtSt; Mon, 14 Dec 2026 22:55:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 981C9608DA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797288912;
	b=SikpmDX+awLmHK3HYDSEK0qqB2anBsqK8ex0s/3e7RM3EeO38R41buj6U9o8blvwSq2Y
	 uNt4x3sKTkDkTN4IGVjRwd2Yp1EzBMTvGrwBzC5PmQEztQDIGlfF8vCEzvWZzTeuc7RF/
	 g7nl2+pkm/03K2PALY5W/f3c6TWIbA6vSFo47C1/V6Z2Gi8laZpHl5McuxDPQA5nUNsvB
	 3MvzPLc8rtGDfZdwQgTOActd5ueCzeC6rgecAXPkOgYqx/dnHvLYkY81K3r9GmI/bFSiL
	 LfEGR2oMYsfhBXtPM+lSEEqKSUVFmWAWcUnHgNgUx5b3olE7EiPMq1pZf5dFlMK5BKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797288912;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
	b=tKNarN50IcdeMaDeT/ph/c6In0LnuBi0LnUJZCOhOUUwLQqPc1nmToZECt/mjT4oSm2H
	 lTgXMBVF02WNMyNhTr5BscWBZMzvi0ZNlIZyOD5RSvjc2ZBv+xn5zCyQX+0UeWSAl9sx3
	 0Avfli4y6t3Op6DrUavXFLz1r1ogPnbG7WkMKzA8TMiYWDBoaDaOsf1SQ8Cr6X6rKa33q
	 FTeMvmaV2czdLYJ+o1TtKtXUqYN1p8J1t68Htv/cd8rvcsXFL9k3nNP1XQjF3aPkI5omj
	 ndkUUd0r/6ecSg/J1UbC/xBsFLYXUCxNowfp8sj4gBJf8lBU9v+rsD/ef0qAuULm/zg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797288912;
	bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qXfLU7NYcvkFOOY8eGyYALBmxAITnBw0M+3srQVMEYcKvavX7swU9tb/y0OoVlqUY
	 no/TR36ZbnwZnOzwgt1o70Rc2Kd9muwu1UCn4MSvtP4QMgRCA8GM18y17QDZ8XYn3J
	 iTl/ZmsWX0hHzHt/997I+YLvT52gKNCgyUTVQjg40cE09bEiL7oo/adZgGyumvKwA4
	 gORv5lbBiKgirLpJH8vc3G936qPnV6jYtskOOnYBuLLGbBLqrbG8BsAozRc0nH37vw
	 h5vXb08vvmvDYpFN8/DAu9uCHSvLbA7cLLO8mQ3QO9IViQnCa4xWSk7I1Xj3B13Vu0
	 1J1bs91SllF0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 981C9608DA;
	Mon, 14 Dec 2026 22:55:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8054813C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 22:55:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 71958400E9
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 22:55:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pl6IQT-u8KwI for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 22:55:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8E94040068
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2001:4860:4864:20::2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com;
 envelope-from=jmoroni@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=Qdu0bGBl
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com
 [IPv6:2001:4860:4864:20::2c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8E94040068
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 22:55:10 +0000 (UTC)
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-4b5138f0991so348196fac.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797288909; x=1797893709; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
 b=Qdu0bGBl25oG4u/vJGxvsRfKiIzxrTyI0g8z/Oajp3BQZZ56C10IOAfqwaTHEEDylm
 ZYHwpCLXUqyVN21wOOUoGE2Nh/FNQlr/zCg/dg2hOT2ntMAHMAKNnzvlDTU0UDja3jCL
 RbgLuZCjk6+szbErzDom24ituWJHnxKW3yJ9ZV0f4fdSBAwfa1zASrpQ8x3hxhcmcZBY
 Y+svhT1fjlsYEnZsOhgYiyYfHKe8x8elisrIqOJeDHxmrWgUgxBLtzI2n7gD9zJo5b1B
 dj4rbJGcKjW2PWGH6RkzHPWxwJNCIwaQdMvn57YIT0DOq9b+gm5qAB55LVV+r2iiZ9nS
 3Sfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797288909; x=1797893709;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
 b=Tn0YJ24hlDQWhMR6G2G3tYwQcLAc1yznfdc/Zr6eNQjvVaOrBKAagran0rqj4L8PFP
 WoGm72bPI/t/kDXAda7a0g72woqdDUNchCa3UfDOREhTCIFtqflpfusKzly8/8eiAF6W
 yvKOyfhopeSuJdFhxjfTmCbbueOWQEyPnP0IzXuVcS9RJVuK57C+ye8/dDVaUGrpoFl4
 MkB9tbi+EuoZFGEj2x2FGzhVilEoOsKx/pU1OF1K7tZxJntTrl/k0VZPKWslnEJMkEuQ
 oKSlswOKOd55WoIRL9mcEFAATFbsLYQx1fAt169HtCihB+YNmeMNZVfRp8juh84IINA2
 fFTQ==
X-Gm-Message-State: APuU4Z/Wcjnq9I1xce51NiEYvK79UV4n1XaojARA8a7yW9NgxYYLE0xZ
 8v4Ga2PwjZHjz1WfhHUdy+HklOojzC7h3uWyUexxh259MP1jRluaupxPyRBg93EoUiXXrVlQ4w5
 NJDquiVsCgs6iRCpxj/hzfCNk4QvDolX4O9VkzVRs
X-Gm-Gg: AZFdTZe0Ue1aKmG0ise3XuIbeCbXYs1xByBuC6wC59QhYioo0q7LloCUAWDsAw1KHP9
 w+552jdZu5Twdmaey6D1bEp7D9yqSZ6IaSp9VzUOCtB05NF9NdgbUUudET+zmd+Hybqn5OqwL0t
 rj+xMmrcU3zPTrlUrbPLrjr7HEu0J/UjK3ttDcUMKOKSZMXS63h0dYJ7SuO9tSbur1m5aT/S00d
 wcE8SqIABQiM5TIhx+bWwerMfgmdXFI7W7caa6brIbZIb4hTk1+z5ajT05cErtsLLu0Ypeo1v2d
 8GFxIXbqaVH0r6tvpYeRsWhKU2gx2gAX4soXeKYEwJRx0qlnR0FCDfzyZ0Rpf5rVAWmuzvnMAex
 nXCjq7VGB++8BmMwB3ieP/5H2NaZPpBbQdfhAM4rUlb6jePkGVdVxDlAkolfnfd2RmzY+IW3OXF
 Zehw1HwmIzVgJti/mRWKgyQsA7p8w=
X-Received: by 2002:a05:6870:d8ce:b0:4f3:4d1f:367b with SMTP id
 586e51a60fabf-506568b00b1mr335993fac.17.1797288908769; Mon, 14 Dec 2026
 14:55:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com>
 <20261212022755.747945-2-jmoroni@google.com>
 <sashiko-outbox-266218@kernel.org>
In-Reply-To: <sashiko-outbox-266218@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 14 Dec 2026 17:54:57 -0500
X-Gm-Features: Aa3M54q3Ya6NPvuNylvKVq-S2pYmuqJs8nngMtOimAeSB0NSIHUB2wrJmKNhzI0
Message-ID: <CAHYDg1QdTjMwayCb04jxvdorBte791epDNVE=SNKVCWvhqS-1Q@mail.gmail.com>
Subject: Re: [PATCH iwl-net v2 1/3] idpf: reset the device before removing the
 RDMA aux devices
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Medium]
> Does deferring idpf_vc_core_deinit() leave the PTP clock registered and
> idpf_ptp_do_aux_work() running throughout the reset and indefinitely if
> idpf_check_reset_complete() times out?

Ack. I will call idpf_ptp_release() before triggering the reset in v3
(where it previously ran inside idpf_vc_core_deinit()). It clears
adapter->ptp so the subsequent call in idpf_vc_core_deinit() is a no-op.

> [Severity: Medium]
> Can delivering IIDC_RDMA_EVENT_AFTER_RESET under
> device_lock(&cdev_info->adev->dev) in idpf_idc_issue_reset_event() cause a
> 30-second stall when irdma is unbound or unloaded during a reset?

This is intentional. To hit this, irdma has to be manually unloaded or
unbound during the reset window after WARN_RESET. In that case, we'd
rather let the destroy wait out the timeout instead of waking early and
risking DMA-after-free. I'll note this in the v3 commit msg.

We want to keep using the IIDC_RDMA_EVENT_* mechanism rather than adding
a completion to cdev_info just for this case. The event interface is
already shared with ice (which reuses cdev_info across resets and will
be fixed the same way), keeps the fix simple, and requires device_lock()
to keep adev->dev.driver valid.

The other two concurrent unbind cases (no vport bound, unbind before
WARN_RESET) are pre-existing and not made worse by this series.

> [Severity: Low]
> Can a concurrent irdma bind miss this one-shot IIDC_RDMA_EVENT_WARN_REMOVE
> event and stall idpf_remove() for 30 seconds?

This requires modprobe/sysfs bind of irdma to land in the narrow window
between WARN_REMOVE and idpf_deinit_task() during idpf_remove() _and_ a
CQP destroy command to fail during immediate teardown. Even then, missing
the event only adds a bounded 30s wait... the destroy then fails the same
way it would have without the wait. I don't feel this justifies adding
persistent removal state to cdev_info for an iwl-net fix.

Thanks,
Jake
