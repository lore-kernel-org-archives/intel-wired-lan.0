Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4683606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 18:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=41R77eeO;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kKPSjfFT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 974FC6067D;
	Wed, 30 Dec 2026 18:06:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ycjkkciTPdNT; Wed, 30 Dec 2026 18:06:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0401A606CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798653993;
	b=MNLERURlu3hdDMvvcg1cN19Rpc4uyfRDR7tSZDnMjzxjA8f064jFxRIfh0Q5Rk0+XxLh
	 Glp6gJvT86fdr5epb0WhiR5sykpoLyXYxl2XAGbsA4fXhvRIeMSh2k8yqOSWgmoTmy/ng
	 Kd2JuxPamoUIdPYwVCEMSwRxZEM530IRK6TLwz2XTjw5Kr44RcvXvJgfvTAQVYGmLmXd7
	 gjQ07M9I9yPeFtEEdXnw+8xflYfZFYrSGx9hiRVlAoIOPu5D7czBArLPqKvmw21i9kGT3
	 oNpwQ+EYbHCcwc60EKPZNygm9W+dL/FpVi8cgYSbe0s9ZvZNL0dYSV7/SIoCXTs49NQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798653993;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sEX+6K07K46n42qF9U6a2kF2KwTOBoWeajeQOgSwesI=;
	b=K2eOI8wuGjFQhbqupVT+HIweBI7JIeCOKuzR0K/qvf+W/zFC9hWnH27aTLtPHGQF9QRD
	 76gRqDptt0b5Jb7L2ZznN9SSUHFtg6OmHOuArkN5eYkfcAi46pRERuCHUh51n+dUzRYsc
	 S3Gu1a8HgyFt7DZs/AAWXThGnQ56wS+mtImcpQ2tjy96Z5vWF5dr6ev+k6euSegSsjHzY
	 WXMR3ZGmpcSd+vOV3kyI46+duriHDeHx/tDrhekVxwThvIIeHcyxwpZr7ZvQeoyG3Y4Zj
	 wwHPGNvzmZjxe3sz1pdTmJ9YdOxo0Pl/O9Nw8tGrieWNCH2kS4vFKk/+0UfGeUZhI/A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798653993;
	bh=sEX+6K07K46n42qF9U6a2kF2KwTOBoWeajeQOgSwesI=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=41R77eeOBLeGtAWY6ZVm04EoG++wRbpK8VYWypcZirvrQqXODDqktzbVo1PmGCunO
	 8TveapDO4Hf83/SFRlLTqxnpuYMpJ/bhNAe+4yqUynBlFUxdYApXaswxfZXZ9eTY8S
	 0ukBUPk7QToJmkaX4yWLYAJdRHYXsOPW37+vsF2DWACN2G4sekypAEtLnY8rI475NH
	 LhlUPRvfopD5xfA4+Smj6jX1RaeHPgeU/PFebRNjoIVjYtHuWjO9qsztRWJdFGhNtV
	 FP6VZd65rvUxe6fMNQissz7ElLkLYw+szcywfiKYCEHSdonXFDc0X5dvHkADxN94I7
	 LFd3/hPP8uDyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0401A606CE;
	Wed, 30 Dec 2026 18:06:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CEF15760
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C0B5680B21
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f03KYtyYBS3Y for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 18:06:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E8939808C1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::745"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::745; helo=mail-qk1-x745.google.com;
 envelope-from=3jug1awckd-ovyadazusaasxq.oayuzfqx-iudqp-xmzxuefe.aegaex.ads@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=kKPSjfFT
Received: from mail-qk1-x745.google.com (mail-qk1-x745.google.com
 [IPv6:2607:f8b0:4864:20::745])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E8939808C1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:30 +0000 (UTC)
Received: by mail-qk1-x745.google.com with SMTP id
 af79cd13be357-953fd87160fso678593785a.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 10:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798653989; x=1799258789; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sEX+6K07K46n42qF9U6a2kF2KwTOBoWeajeQOgSwesI=;
 b=kKPSjfFTJPGIL+gVDNiTWyvdM/UsCuY6EtTHe0nBd4aGlAAA/scX7WNlT8i7HRV+NH
 4bslFBDbKHkGQc2RFrW97VefX5263kzQ4jmC7d5H79s3roZMNpfjNFJg0wdVdtz/kCLh
 JZvh52x+kf31Uf/PX4lBNNjqOKWn9y9jXmumqqTKRMIRqToFhcEOpWIExI1t3nljHJjw
 tF2Cp8vDOSwvmFXzb4aSzGfNiUcV/bp6bLQ/09U3xl3Df26kP2v/15u/86ghaPpqetzB
 6fvXDbttoIn5Wo4x3HGjJU4Qi8jeAozZ/qQizO0p+fqmsuSGLuQKUBMNqiIp11hWtPt+
 pKUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653989; x=1799258789;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sEX+6K07K46n42qF9U6a2kF2KwTOBoWeajeQOgSwesI=;
 b=HHfolHpm1SyfMMTyJ5CybvvgMiDjZKl/SnGOH/ea0EBfLUd40H+sVOBip2m+wDYMlP
 wlRsvJLGQhlo+7mxTQDGGGB5JXiW5ySBjv+kc2UmN7Ugi+SeF4MD96xtIMVtg7XB8Qd9
 jRqQK5MSZ2b5ANPgmGyUVeZz2uQ05la7Q1Je9M1PMt45vhAydwaGSYppF0dzpUk7FXL7
 9oO/OXx7jml9/j+9XHxQIsP1gTynqVpmW5UodQO+/Gs3vpDmBKMY07z9QFdQW7IQSH9i
 HZrefMKs+WQodPsQKQL3+zS3yHouAvpiCGE6TvkjX0xb8+D9VRvaJSEe3+sTxjLf92Ix
 3C4g==
X-Gm-Message-State: AB4q+uG3p5/tn931yhEEbqQLASgUJt4nz6fshzr8Rgt5DiurauRfwmLd
 maHDeHLdhN+vMqGtn0SfzDt1xB/sFT1rW3f9DAeAPWZjyjjzF61pqFTodRf45t/A9E6nyu7gcYq
 j77f7uHVk/NwwvUr61mpiX7G9UsZzIM5FK+hUOxJ1H1m5zYlzPykp0XwjyiucJCVuZXlE433jCi
 DUgF9DeTf722i5UdHf8YTgDmX9jF3777bZG4wZ5XziNE3yfRHasvZPb70=
X-Received: from qkhm10.prod.google.com ([2002:a05:620a:220a:b0:953:5f8b:3403])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:a28d:b0:94c:b660:d28f
 with SMTP id af79cd13be357-9562b554921mr3418809085a.18.1798653989097; Wed, 30
 Dec 2026 10:06:29 -0800 (PST)
Date: Wed, 30 Dec 2026 18:06:17 +0000
In-Reply-To: <20261230180619.3046891-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261230180619.3046891-1-jmoroni@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230180619.3046891-2-jmoroni@google.com>
Subject: [PATCH iwl-net 1/3] ice: Set DMA max segment size and segment boundary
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
boundary for every device. irdma shares this PCI device with ice and
maps user memory SG lists against it. Currently, irdma sets the max
segment size to UINT_MAX when it registers the IB device, while ice
may already be doing DMA, and leaves the segment boundary at the 4G
default even though it does not require it.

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
boundary mask to ULONG_MAX in ice_probe(), before any DMA can start.
This avoids changing dma_parms while ice is already active, and allows
the existing dma_set_max_seg_size() call to be removed from irdma once
all of the parent LAN drivers set it.

ice does not map SG lists, so the segment boundary mask only applies
to it when a buffer is bounced through swiotlb or with some arch
specific IOMMUs.

This was identified by inspecting the other irdma parent drivers after
encountering the -EINVAL MR registration failure on idpf. Compile
tested only (W=1); not runtime tested on ice hardware. AI was used
to assist with auditing the LAN DMA paths and drafting this commit
message.

Fixes: f9f5301e7e2d ("ice: Register auxiliary device to provide RDMA")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/ice/ice_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 01f535abf897..7612b553955b 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -5178,6 +5178,9 @@ ice_probe(struct pci_dev *pdev, const struct pci_device_id __always_unused *ent)
 		return err;
 	}
 
+	dma_set_max_seg_size(dev, UINT_MAX);
+	dma_set_seg_boundary(dev, ULONG_MAX);
+
 	pci_set_master(pdev);
 	pf->pdev = pdev;
 	pci_set_drvdata(pdev, pf);
-- 
2.98.0.rc2.307.g244b56dba8-goog

