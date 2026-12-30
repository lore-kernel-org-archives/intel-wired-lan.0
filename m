Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC89606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 15:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AziPFBE8;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ai9ldHYT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54DFF606F1;
	Wed, 30 Dec 2026 15:10:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aakozHRJevPm; Wed, 30 Dec 2026 15:10:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C83EC606D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798643453;
	b=RwrflS3+kfmXDW6e0QBoBrum4DI44R7htc1usbHvcDKOYVv1wuvHXef6XYzH9tvxW0TU
	 v3D50yjdoXfoR60u/s6eAwgRdR/7GiLpjVeFbhYlJl/AEZaj7Ef8sj8zypjdl5giI3qsh
	 x636kP/njaUfC59Q6ImEkYxeda7JDvknIUFs6k/8kJPZvcay8uGkpS6YQIhPvPSLymQUC
	 9DVZMqB07zZ+MgiTFxobCf9mQQa4aZWUIh0EThmgBgysGJxAw9bS4HBKBdM8timDNrQBn
	 b2187Npd8sI8KtJD3fydGkAV4RgWtkYM2D/a72YQjSMj9IGZQRKGNWoyPMCkryk6XwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798643453;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/NkH67saPHpxM+DzxpILfbUA0SGFF97d6TYaPVHMv38=;
	b=nAx0svlc1HrZrkFvSIj1wfq+BXTTYJ5UMymTlJaJfb4ABUyCzIPYTtn/RTerop0yCdy6
	 xR90jYCDfaeocbL85sIQuA2V+dJIbiFvBFtGyQ14PXDKRarjlaplpwajnbWOjJNJtefvj
	 KfAtlPnl9PJzeOGEdnPBDH/B+OSqeXss9zdQpFuW+LsjzSWg77AQ/DZ4WsGpz95dVHm0+
	 B3oxY0TgVSuwaniDZmI30+JvGSBxNKsnMuoRCNjsDyB0cDU8Mk96KYGCYEyxSnatJTh3D
	 3qWq/XQJHL6zhJHEOALoAHq8tmFbLPkykRG6WqnlIDsm+m2c0AeoFhoXcMBPkPP7inQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798643453;
	bh=/NkH67saPHpxM+DzxpILfbUA0SGFF97d6TYaPVHMv38=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AziPFBE8KK1QGM2MeI8Pqv2Ib/r5i9B3K/dbUQfUI8o/mjdzmVoiA4FcUHWTnSG3z
	 Bf6TCT7wzEH/QljKrcRW8P8nV9cIKzRdJNAZ3pgwTH/LfPHhDAMZ1njPfwvK/vnU+G
	 1vqkPTleaZuV+wgsMcVVDIn9oVp8s895q05OD+r7gCeYJnCCjvzZQ3A6DVO/Nz+SD3
	 EYwCkIKMT6dgEHYd+4az/CILNML/6WsrvK71ZEMNPXAE7p7nxcN+uMfnvPa9MeYYxw
	 cLxw0f3x7aJOhJLgFlhAip5tf6cdFmb9/kTKT2wUXZByTGVWkwwZDen3YBVKs2tcHT
	 vtKe4GcOUt4WA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C83EC606D7;
	Wed, 30 Dec 2026 15:10:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AAA96D32
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 15:10:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9060D404C8
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 15:10:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id faWsaHEBXueQ for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 15:10:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8216C403EB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::746"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::746; helo=mail-qk1-x746.google.com;
 envelope-from=3-r41awckd2wgsvvowlqyyqvo.mywsxdov-gsbon-vkxvscdc.yceycv.ybq@flex--willemb.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=Ai9ldHYT
Received: from mail-qk1-x746.google.com (mail-qk1-x746.google.com
 [IPv6:2607:f8b0:4864:20::746])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8216C403EB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 15:10:50 +0000 (UTC)
Received: by mail-qk1-x746.google.com with SMTP id
 af79cd13be357-95370f75e01so983866185a.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 07:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798643450; x=1799248250; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/NkH67saPHpxM+DzxpILfbUA0SGFF97d6TYaPVHMv38=;
 b=Ai9ldHYTYnfF3hqfeilOmFGe1g28xyWB23Vjlxmfmg78Zpi2rjKkCE48nSzHh978R3
 hW8J3yfxgSEtVDl7WLHxQc7l+ULuBhTtgZqOaNAaXhxog0WMK12J18ZGJVirEJMKcQOc
 vGUyzOundbe11bkwb5+MThTI5hYefb3BG9xzbSOSNL/OHRL5x3m7Dwms80UGYkdEBhQa
 h2sp9zCORFrOYoh0ePxTXr0Z9Ya8LQlbnNMuYxi5LcHQt0ZEGsIKw0T6Z47ltEIcaeao
 HWhsRFkblclmSHb3Jzy8xEuUJVvXpXUKC1aCp2GBuv13y2KL13y8Y9L/PhZcZ8TSPpbc
 ae0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798643450; x=1799248250;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/NkH67saPHpxM+DzxpILfbUA0SGFF97d6TYaPVHMv38=;
 b=ouhMsvd0uDxYE3WxlVBbUMyuxp3nZvVvZOT173xE7F9Oov0sxXahdMsKbkWNZjUk/o
 bF3HdyuH7BB7X5tuRLy9gnG8TELi/OM3r0Cn65ibxlwa0uYuht27/Ta4X6tOW5KjgVvx
 L2JNNsSeYQgRpb1ruVqkye1u3XfnjGAVpUFhDDyCoA49HxfN6Q3xBO4MUg4JqQVWxk4l
 as+qYUu4miOpkzJ+5kVZ2k/I387qFfEFQo2kBjftc2Lg2padzkW4UjC3n1xKzhdrQsFe
 Uxbb3p0UaPhMfm67P9vgmy2UVviSB4UeeY5dzj+41FUQWDlPPCxJm+sjzO/iRV6GWOKp
 e1Ag==
X-Forwarded-Encrypted: i=1;
 AL+hErEfn8H4JCxPqLS9YUI6vXblmPW3gv/R5FbpzHltCjVYR74iGmQ235+IyuLsntu2no6QQa9K8e1CL6G0g8yA3Jg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGtltu+zriRSbFZhlD4f54II8KNwgypl1mJAwotUxMXKKHzfqad
 6W7Jqpc2uppHoxXSmH9ZlzHEen149PDfYZQ2er6yCDebXfrRlZBT7nz/4lHH8GDZcbWc/TtH4IP
 GAcrmnd/lSw==
X-Received: from qknvq6.prod.google.com ([2002:a05:620a:5586:b0:94b:a6:99d1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2946:b0:949:60f3:1cdc
 with SMTP id af79cd13be357-95629a30f11mr5068047685a.10.1798643449115; Wed, 30
 Dec 2026 07:10:49 -0800 (PST)
Date: Wed, 30 Dec 2026 10:10:48 -0500
In-Reply-To: <20261225110719.158631-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261225110719.158631-1-shawnq1@163.com>
Message-ID: <willemb.21da9774c9810@google.com>
Subject: Re: [PATCH net] i40e: map RDMA vector zero to its head register
From: Willem de Bruijn <willemb@google.com>
To: Shawn Shao <shawnq1@163.com>, anthony.l.nguyen@intel.com
Cc: przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com, 
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, Shawn Shao <shawnq1@163.com>
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shawn Shao wrote:
> A VF with RDMA client support can send VIRTCHNL_OP_CONFIG_RDMA_IRQ_MAP
> with a valid CEQ and v_idx=0. The vector check accepts zero, but the RDMA
> path computes the VPINT_LNKLSTN index with vector_id - 1. For VF 1 with four
> MSI-X vectors, unsigned underflow maps vector 0 to register 0x25008, the last
> LNKLSTN entry belonging to VF 0. A VF can therefore alter another VF's
> queue-list head while configuring or releasing an RDMA interrupt map.
> 
> Use VPINT_LNKLST0(vf_id) for vector 0 and retain the existing per-VF
> LNKLSTN stride for nonzero vectors. Apply the same mapping during configure
> and release. An isolated register model checks the accepted vector and both
> addresses; the i40e object builds successfully.
> 
> Fixes: e3219ce6a775 ("i40e: Add support for client interface for IWARP driver")
> 
> ---

This commit misses your Signed-off-by

pw-bot: cr
