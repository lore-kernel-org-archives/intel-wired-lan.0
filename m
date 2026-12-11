Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B69F606A325
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 17:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=2XkDnWa4;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SmQSR272
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB3FA40BE8;
	Fri, 11 Dec 2026 17:26:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KivuNcIpxzPs; Fri, 11 Dec 2026 17:26:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6824E40BE9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797010008;
	b=Y4OPS8rYG1tesAo9p6uvDaxO1DLzsZ4XpUQztdRvo4zDTqfhzrFPPHP/qq2rYum/3yzZ
	 wJ2gvk8mWa/X01OXUX047sfXEWzdwLQqvn4zQPQ3Y4IYLnLlPXtc2r4/oVLcDoBNsbbAX
	 Cm2x4OYgqKOw4w5q8rSMCDAtAJywKOfQViGazR/QSOdIPuSzRH+OMud8lil7L9fJhUmYw
	 4S5t3EMp9GNxcwDdcqad+0rnVUh9bAf3BUbZJYe2teOoJVDAHw8YhLD0VF9wpyNWd9Iy4
	 SaZEdfC5AInnmlet3If9wZCpmuMXLzFw3WRZYnFiZgPPy7aZHvOhehTyVFxEiNEZ4nA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797010008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
	b=GJZkn7kv7t30+r/Y+ycvYj3WllC4K82tZgYY1UQnDOnNinyPJvcVRjY1qItkoy7AvXcm
	 5uFwXdgAGT+OjbJ4JBwmrb3zSaY/v9XZqlrkO+DHazcesU81xJLyBGr86iFILPHg49eiU
	 omuuispgUO2mGj0IjKzePFsx79wR4icT9VLRYGXoMXlNbptL2VGuQi/uCnzIw/y0OB5NU
	 VeNzMM/x0FQfeYq1zwTFT1EOl2gSzpAgI88azof3kD5Ys57HD9uV2Rn9T91NqGtYsQRz5
	 BEU+wjWLydsU5XFZGmE42AbPe4uVjo96EqRlDT2Z3eBIpr1XYqA1WsOVcaMqROHwpyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SmQSR272;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797010008;
	bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=2XkDnWa4XpD5z5iDBatFIojMdVI872J/f3JKztgQkrzedbpohpx1lFQGTEF/oTsRS
	 O4jLO7knn7zUv4Tj+nwYT/KM+WBMfPuXgWsfX5FbEEiBD3VrDhMKqrgMJ917dOjQpb
	 b6v1zAAm4ud8tpOXAwQ1MuTt2SLW3W1+p4Rks06/X2WhGKS+AwufS4hCjwR87WzBDG
	 rsvX+7cuCHVyWvtZ5Qvg3z1hcGNgUwApGm8TlXgzbg+KNg/1R2GFEcPX2MURdL9rze
	 yiShDVyOQVxWxHda6Jr8lLryvIzwvKcWI2i/lejptzUvw3GyrUnWzJIDAfFCK5RTep
	 WYXjILfAEzN9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6824E40BE9;
	Fri, 11 Dec 2026 17:26:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D7C936A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 17:26:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5F4C440BE9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 17:26:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0otfJj9UyQjE for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 17:26:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A791C40BE8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::22e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22e; helo=mail-oi1-x22e.google.com;
 envelope-from=jmoroni@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=SmQSR272
Received: from mail-oi1-x22e.google.com (mail-oi1-x22e.google.com
 [IPv6:2607:f8b0:4864:20::22e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A791C40BE8
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 17:26:46 +0000 (UTC)
Received: by mail-oi1-x22e.google.com with SMTP id
 5614622812f47-563a0462094so585950b6e.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797010005; x=1797614805; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
 b=SmQSR272VfwRf2gOnzmgripzLYW6h4ev+oijDuV6ArmPw+A2oLgfrQM6DRtKT9C/2A
 7lPSuoVoSUF89V/n6pWO9LtCKCeJYWe/WTLltsm5fxwow7TPrOYZfaHs36XaS6k5FXsW
 7fjIdvySc1jx+w+vYv86prZgNrr5Sc05ax3AlQ/rd6e0+y+XwsKX7th3Vfwi6AtyCioO
 DWmnEdbpnGH2613WF/t9e6qd6gliGPf2lhwWUTiedIOtrvJcVTl5lgMh8hiSMCSYqSdn
 X8krEMHGpqPuFGMl2bnQTFsNbTQsl02LJpsYH8TFDiImVKPw5UHw2VGCksxf7yG10qjw
 sMnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010005; x=1797614805;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
 b=SZeg05jFhoGjcWTLq7kN+ESvNfO5BWYk/wyJt1RYQzoFetMm0iEbkZJdSkb0CwooKk
 /JAep2CtpBfVvfsaILV5GCeLw8gPTcKQGk1WH5Va6iBRTTCMmgGQP89707lZdXydsmZ2
 2rQ0X40cA14Kwztkf4eX77UdY819wrIrNrsnnlzgRVIIohjLdCuwYgFASoVFZJgxqat3
 fblq/a3a320sE+Vc+kSDk2br+DP6t2cjt/v2nsKdaSOkLB278eChZ5HPHK04RtBu8ar0
 oz7ECbRy1iqK7nQxeBBTtwh0OKB704pSDBMxMgNKz3X8VcdmW0yxSDMhgQYCo93cdXuk
 c2fw==
X-Gm-Message-State: APuU4Z9AIUBPsOv7ABnm/gMXlCMSgFBzifWah4hg8rNPB3uwXtF99WIL
 Rh0Zm1n9uAfdU+k+YrzDb7ILnGuATO0Lnx7bkBuCDFW7HnJXd3jR1vWRNdItea6KPDZRCLj2Mqa
 n5rtgnBprjqoO/SyamxBsPlMfL025ftqjWGvsgRIL
X-Gm-Gg: AZFdTZdLm/oHQ87/jdHLhB/cLlxWheRgyu63FNUkbFP+pSywZsStWQGcDaLfTIrfzPu
 6sDTp8E6eL3Nw8EnXJCGC5Bm2N1pQLBDMKW9rcj6l9wkmTdSJ8S/ucRrVuVTdKLXRvtOcua0t42
 4+CTbmhgzTjgpLNuvRN9YsOsFFBh7oONViHo+VyQRQfilEFzPihXv/kCveYrgtf5hf3QzC/qHYj
 UUa5ByJX1hnQ71AWirpYKxa1JPC53YWOx/3+cBbno99La0/NN+bw2Ew9QL1vtpBG6e3JzDEaXNF
 aZUkd/ecE3tq3V2hqVyUXhqR+YDy/mMaeX2LDhas1ZhZP2Gy+gtEN5MmmqujecwQFW7a/mJHzD4
 P/67GP32sr5913rjPoPuZ0X8ngUV3hpkdmvRruehaeKFOhJoWfdA8okuF4lqHU5Wufz05Xznp+u
 SgA5vxv0JJtKrIepo4aupxkP1wGXlxQ46q3dvM+HExhjJdmC4LzWmLAJs3
X-Received: by 2002:a05:6808:c137:b0:572:878:fccf with SMTP id
 5614622812f47-57fc6307308mr3405401b6e.59.1797010004834; Fri, 11 Dec 2026
 09:26:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com>
 <20261209030522.1257086-2-jmoroni@google.com>
 <sashiko-outbox-260020@kernel.org>
In-Reply-To: <sashiko-outbox-260020@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Fri, 11 Dec 2026 12:26:32 -0500
X-Gm-Features: Aa3M54rz28z6x5YsiNJIqR5jQHPOStmCUrd4QK4rp2ySLfl5glhXAoaXy-s-skU
Message-ID: <CAHYDg1Rs6ymNciD4T7-J+EUngj7y5jd+29M6SdCcrZzBHJTgOg@mail.gmail.com>
Subject: Re: [PATCH iwl-net 1/3] idpf: reset the device before removing the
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Medium]
> Can delivering IIDC_RDMA_EVENT_AFTER_RESET under device_lock() in
> idpf_idc_issue_reset_event() prevent ig3rdma_core_remove() from waiting for
> the hardware reset to complete, leading to DMA-after-free on a concurrent
> driver unbind?

This is a pre-existing issue and is not worsened by this series. In
order for this
to occur, irdma must be manually unbound or unloaded while the device is
in use with active RDMA objects and in the middle of a function reset and
specifically in the window between idpf starting the reset and the HW stopping.

Prior to this series, this condition would occur for _every_ driver
initiated reset
which is much more likely to occur during RDMA activity.

That said, we can improve it a bit in v2: I will remove the complete_all() in
ig3rdma_core_remove() so that this specific scenario at least goes from being
a DMA-after-free to a stall bounded by the timeout.

> Signaling reset completion without taking device_lock(&cdev_info->adev->dev)
> would let ig3rdma_core_remove() wait for the hardware reset before freeing
> DMA memory.

The event handler has to be called under this lock. It is what keeps irdma bound
to the device and its handler/private data valid for the duration of the call.

Thanks,
Jake
