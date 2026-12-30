Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AAE606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 18:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=x0aAzwKT;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mJ8UyUTS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8806C606CE;
	Wed, 30 Dec 2026 18:06:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id khz0yDOxV4Cf; Wed, 30 Dec 2026 18:06:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E761E606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798654002;
	b=LDIpiczEHLk/kp3grzOYpDDqUxzA1CTQKgHOacEh7g8oZKAnEDh5kg0NeHWc3l//7CcN
	 PL2GrRy62rJWA4Z7TEnd1glKF4mlvdsy7o0vo7oPwSnCatddae+w/R1cjru0uvJaMYVrU
	 SrIDZ7yU8mOdvnhOoxoZI//7db4oKEJOC8XY0xyedS0r32kpXdJ5nTioJRo9224njrGdV
	 lCvPeWV45KqbEffjaO3mjZrkHs5VnMqoFsIv7snfSoO3+6uQm0vgIwus1uRFFhozciFRA
	 xwTpmau1Lm2Gc+bp6gXCS46InvGqpKVq0oxBpdOFLHpqUgURCRJWwvE6+ReXcYnvCaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798654002;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Qykcmwj1h/bGMpliMCpVSwLd5i0TqoAw4S2wR4RQ4gg=;
	b=tL29SagAg0c7SWh5k3XuOij+hYg3LqSxcKlL/5pu1ofCPI4cuv7gSuM0/P8A3a4Hw6w6
	 muHDC7yDfKKtMC0SBylzLg2YK8dw4uBjVydmFa5P037ldZIv96PtyNAmAr0MBUHHbbjwF
	 bCkBhCLYs1U9mwimxIs9MYxWneEBK03hlCVThLcIH6Wkh6jd1xbhtOaL+n0MluQS4Lg2C
	 gaPkBEVzeEauS5A+fvBnqvu2rqr5Xf1YUjCgoOu1NQwiFP4bes/L6qLX7Gd3wWxOmv75/
	 dIKpcG+V05y2cZZtpBQ9yHpd1/LYujjzfvL3osLQqEOaNbgpvxi/CjPnttlEe7uatrA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798654001;
	bh=Qykcmwj1h/bGMpliMCpVSwLd5i0TqoAw4S2wR4RQ4gg=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=x0aAzwKTpLya5j3qN+h00lhmSoQP5yhIdy4iEY7fXplpM5XF914gxStefCU9PLQKC
	 NiL3gMBZVWKGcBJ/X26Tuk8yey5Q2BMfoqwKWTLxP2rtM64GFGPII5trxA2MQCfrH0
	 ZTdiijbBGRrhqKHrbhdtIqSgsbaYyY9zOAQN1ES878X9A6PDYRlzXgEuLhwYOzB53s
	 SuwWBkxxbo0leYs486GjoKIod0HAQcKZSRh+xMGKNJOdydC/paYgpLafhCEGVxHe98
	 mxZFWkqUJFeZ9VM9M13elsscwYqri1aGcFiOqn4iX1OSdQZr8rrbV3IG9TdkKnv+i2
	 rO/REseSFXPiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E761E606D9;
	Wed, 30 Dec 2026 18:06:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 14E6F760
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 066F84007C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 05GwEXhDfnas for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 18:06:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3014A40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b148"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b148; helo=mail-yx1-xb148.google.com;
 envelope-from=3lkg1awckd_mehjmjidbjjbgz.xjhdiozg-rdmzy-gvigdnon.jnpjng.jmb@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=mJ8UyUTS
Received: from mail-yx1-xb148.google.com (mail-yx1-xb148.google.com
 [IPv6:2607:f8b0:4864:20::b148])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3014A40079
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:39 +0000 (UTC)
Received: by mail-yx1-xb148.google.com with SMTP id
 956f58d0204a3-68216cef898so9930186d50.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 10:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798653999; x=1799258799; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Qykcmwj1h/bGMpliMCpVSwLd5i0TqoAw4S2wR4RQ4gg=;
 b=mJ8UyUTSK25u5C/gMPM+rq4qdvOA0+y2QUKSFynB1Zt/+5AE9wb+Yp++we8qkGICiS
 gOmD1P2B7ECBND2kH6fMbWM5SSsF82z8ykdhYmHIyg2gi2owqIBfOUwyfQKFvmNYb2xE
 HzSh6ge9x4L3ioCTk2onDTkaptWKoBV2+N1UyxKthBgXIUolvpH3HDKKJnEWjYwJFMmz
 vHU8pmgFq6rhM0iezP9wFOahJ8jp1H736gU08NmNfarsW8Ktgc5g4I7Oj2n9cJvwZPzF
 wDPojlz/1Wdbz7oAxpbRqMw2X95x5xJVaSCdd8Mw0Qu5Zehhi/qHrNEbahYVdNBkNgJj
 +onQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653999; x=1799258799;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qykcmwj1h/bGMpliMCpVSwLd5i0TqoAw4S2wR4RQ4gg=;
 b=bn5tPK7cZ4hG+JXVsUk1yIXIM9v9eUexux5eO3WIn+c60Qol9kMlnu2r9b+irP3IkS
 JFG5B0aVv+QfmMLswfq8+wdl0hLKPoGcbBmjrPEoSOD5epOZ/GZ8r6q9VMnoBefUHf7g
 9HwMpl4HDcKoVpVSB2Yqx+B6ACaRqrwz4x+DYh0t3iCbNeUC1DUNEOHlr6x5wN2tIvZU
 X4aeQfr0ny9TxR7jaFXzjxvUIlxISr05She+hU8xZiK0nbHsV6QtJ//vjYyKr41gkBGI
 PGEvarg/u9eJwl+2BZeWpBhFIOcFhbQtOmMY3efjspk9aF5SXm+HSwJug30OEP5hyel2
 rtrw==
X-Gm-Message-State: AB4q+uGldKEs0TN/qqQ1XkO43TeHdHMz+n7/lfWy97DOjhy8Ex0odZpd
 GwUVp2UPcWX9yNQjUNQpciLTFb7lKsm56A6CCcDZFhteVqtE+DkKEE7K/YZ4Qpr34Hz64mxlsQW
 QXzw0l3KdftnibuZKlIjVt24qUCjmUSxsLneUmS4HKaRagjWr1q6twa3n13zSjVE+1iiYKtCq59
 0QrIKqA0GT+tnZITzkaxepn+wUzuPbe7RJnaWIdfDqhkiFPZyFMkTo5WI=
X-Received: from yxah9-n2.prod.google.com
 ([2002:a53:d049:0:20b0:681:dd38:9b6d])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:130c:b0:682:6c6:2129
 with SMTP id 956f58d0204a3-6820eba3addmr7662321d50.109.1798653998427; Wed, 30
 Dec 2026 10:06:38 -0800 (PST)
Date: Wed, 30 Dec 2026 18:06:19 +0000
In-Reply-To: <20261230180619.3046891-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261230180619.3046891-1-jmoroni@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230180619.3046891-4-jmoroni@google.com>
Subject: [PATCH iwl-net 3/3] idpf: Set DMA max segment size and segment
 boundary
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
 tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, 
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
 jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com, 
 david.m.ertman@intel.com, brianvv@google.com, decot@google.com, 
 Jacob Moroni <jmoroni@google.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PCI core sets a default 64K max DMA segment size and 4G segment
boundary for every device. irdma shares this PCI device with idpf and
maps user memory SG lists against it. Currently, irdma sets the max
segment size to UINT_MAX when it registers each IB device, while idpf
(or other RDMA vports) may already be doing DMA, and leaves the segment
boundary at the 4G default even though it does not require it.

The issue is that behind a translating IOMMU, iommu_dma_map_sg() pads
segments so that none of them crosses a 4G aligned address. With
segments of almost 4G, the padded length may not fit in the 32 bit SG
length, in which case the mapping fails with -EINVAL.

As a result, RDMA MR registration can fail if the memory has large
physically contiguous ranges, such as adjacent 1G hugetlb pages. When
the padding does fit, it leaves a gap in the IOVA range, so
ib_umem_is_contiguous() returns false and the MR uses PBLEs when it
would otherwise not need any.

Fix this by setting the max segment size to UINT_MAX and the segment
boundary mask to ULONG_MAX in idpf_dev_init() right after
libie_pci_init_dev(), before any DMA can start. This avoids changing
dma_parms while idpf is already active, and allows the existing
dma_set_max_seg_size() call to be removed from irdma once all of the
parent LAN drivers set it.

idpf does not map SG lists, so the segment boundary mask only applies
to it when a buffer is bounced through swiotlb or with some arch
specific IOMMUs.

This was discovered on an arm64 system with SMMUv3 and an idpf device,
where 32 GiB RDMA MR registration failed with -EINVAL on a 6.18-based
kernel. Tested by backporting this change to that 6.18-based kernel
(setting both in idpf_probe() before pci_set_master()) and verifying on
the same hardware that the 32 GiB RDMA workload and multi-flow TCP
traffic over strict translating SMMUv3 domains complete without DMA or
IOMMU errors. Also compile tested (W=1) on iwl-net. AI was used to
assist with auditing the LAN DMA paths, drafting this commit message,
and running the backport verification.

Fixes: f4312e6bfa2a ("idpf: implement core RDMA auxiliary dev create, init, and destroy")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index 21be83dc82b1..fbb8bc8b70f3 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -65,6 +65,9 @@ static int idpf_dev_init(struct idpf_adapter *adapter,
 	if (ret)
 		return ret;
 
+	dma_set_max_seg_size(&adapter->pdev->dev, UINT_MAX);
+	dma_set_seg_boundary(&adapter->pdev->dev, ULONG_MAX);
+
 	mmio_info->pdev = adapter->pdev;
 	INIT_LIST_HEAD(&mmio_info->mmio_list);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

