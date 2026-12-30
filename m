Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C85606A683
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 18:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9sCNDEUD;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VkFx9mgC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5680A40525;
	Wed, 30 Dec 2026 18:06:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sTpH5SsxuGfV; Wed, 30 Dec 2026 18:06:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B585540583
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798653997;
	b=IW/VRN9soVP+L0x+kFBwO+YvPWzFfAgYCFI5leoh80Pg7c9xVdbcLQE0V+xKHPcbo7Or
	 JpBi0CWWAuGMm8XRwiwnq45MU4WFcsycE3PDkarGR0dl62RvW0pfP6flL3m7Wp9HO4rMu
	 TvWFsFQ0DcQ4Qsr9Tnxy/32DJ5+poXFM58yqsM92hKldipHbRZrvugH9muIBF35eGk0x9
	 CA9ALctZO7n106sseEx5yW4X4Yk99K5gn6zas75WfTec3oe47qM4Tvau5KJjM/D9GdbWn
	 FQ6UzNMe/D0XjImfNAFGWSyDdRjQLrTQbQDfvBqdFXent8ITMAG8UtTR8xiq09m1IVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798653997;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KkknIdGUSUk12n4cmU3ueR3zyQvBC1YEMtDH4Et8hL8=;
	b=o9Jk3SSrHhYOMZOh1vwqOVuy02UdgiMRLDH35pbGyVFaXbnNUhJOU0Y7g7DilmwaS6AV
	 axz1d+ae7zB3BkPTBj+iCKKJQrjtquUFEIzJ8k9kuNGy20h7af9XQD5cBV2oBAahLh+yl
	 IaxNuCu3XAKkgG/MQvsX3/aoZBIVSu8VhhV2S47mgu7JVrgXp90n0EUTn9xHJo/YP92nU
	 zu8NLX8Y8qCfvHyz05eq3adI5rx2pYA99qUzkjS405Ldctri46Os07E2QR8vHmUgKLHHZ
	 7GUXKv1tlHQD3/p99eMwKFCEs1Hbv1OzJQIi0F2zzgkCvCAcEFW7eptO2luaPjXFk+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798653997;
	bh=KkknIdGUSUk12n4cmU3ueR3zyQvBC1YEMtDH4Et8hL8=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9sCNDEUDU++AZ9AP5dTINo9aaAKwy//Jp+OAPuFaDiHXiXGXq7oYuasHveyGPBVy6
	 Q178tQ8jH8R0WVGRsA2x1CWAjmlKUGLrQZFABIYfMRiSSFTz4iTATPnq+J22VJ+cDE
	 j7MrzxzMAGoTz1r3tP96ZsUlMwY90tnrEZIpaYhY7eKKzQsRNgQRDgG6R3dTrenzqL
	 0gBotW0jjnvgnCKEjuhfSxrJLpreVXlNVEx4SnP7rNZkFVuavybu943lcoVR8VEhVD
	 n0fORyDqFP0n8cvgXm+Ekb90272Ob3O/WdMHRV/XrfzEoag3SYBlhvUNpZOnDAw6Dj
	 zrI46p6Zd/VCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B585540583;
	Wed, 30 Dec 2026 18:06:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 15A4CD7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0F5C0805AC
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3CuCfpWN17ke for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 18:06:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4097E80440
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::847"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::847; helo=mail-qt1-x847.google.com;
 envelope-from=3kkg1awckd-8adfifezxffxcv.tfdzekvc-nzivu-creczjkj.fjlfjc.fix@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=VkFx9mgC
Received: from mail-qt1-x847.google.com (mail-qt1-x847.google.com
 [IPv6:2607:f8b0:4864:20::847])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4097E80440
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:35 +0000 (UTC)
Received: by mail-qt1-x847.google.com with SMTP id
 d75a77b69052e-5624770b853so21672351cf.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 10:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798653995; x=1799258795; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KkknIdGUSUk12n4cmU3ueR3zyQvBC1YEMtDH4Et8hL8=;
 b=VkFx9mgCTi6o+H/F9zThgRAoFXCj5UM/SK20RGZ3AeCm9R2tLv1CuaqpFbqqSfxwNt
 EsHsyfbNoKfrO7EdESU//lc35fH/5uYcE1YFqmC7z6PTElzSBBZ/SNHweL3skECBb10t
 VmCQFs2l6iazzWDV35RisxB7F7oxa2gRaxQKrUIHSSPKEu2kl54TEFANmsdOAtlHtNMR
 oDH2sAYp8G92W2vvhjZ1k6skTfl8LFwz5Gr2C3hivfT+bVnlO4NnDhiQIUf/bAvXoimA
 82lIpkMLoj+oRAplKcBwTBwdpYUnA6Yk2jB7cdZ0PNZY7m8zpQnOoBDzSOrlrfigCYKi
 PKDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653995; x=1799258795;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KkknIdGUSUk12n4cmU3ueR3zyQvBC1YEMtDH4Et8hL8=;
 b=R6anYhIGxJKxZFXIm7emN+Oj1u3XLaC9uOuRdcAmyAsLQOHBWo2C+9G9frQC9OTxKl
 AHVi2eDuQQdwGBxvk0WlcKy0LJ7qh4S/ha7pJjKn1J4zzSKe3La21gADEn+c0vNFUEUv
 8sFwPOVrSy3U0teHKi8VLt5ulbTaWpyNR0+pbudV1HuJQ+xMnbigEkTGBnG2XzLsg8oL
 xdM2/1RN8fhS7BlvYswIMjrjRDb1PCz7E8PiY9hYaRIqrGQZ/e5w1HU7HwY+s6ZTt2cg
 D2zJAFBg0ZxG/CzLsMR6d+3Vzy+8DDhrT3prARj0/Nl38aNwXbVjLlA9LFqsaCaD19Vi
 AHlQ==
X-Gm-Message-State: AB4q+uGondaG9o28kHxLNUpvpnMvvmPccEKix3koYtjmq/N0c4Hneci8
 fTd0gQrZxyiDagW6tFGCy5b8YLG2Utnh5x/oGQVdq+mlFfH5O8OT8e0G+PTU5E3GKPGprY7ySCn
 WNUdE4yR14hz1WWl+WPK12oykOEyk4zZgJHlwMUEZHPdCXF7KBoU8Lk27hj8EQiUoM/cEhgQtLI
 x19ge6h3cLit6baTBe8i2xp0AdTgE1l6HjGsGGx25panIGTKXipU75naY=
X-Received: from qvbt11-n2.prod.google.com
 ([2002:a05:6214:854b:20b0:921:117d:e10e])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5f0d:0:b0:560:940b:7380
 with SMTP id d75a77b69052e-560940b7c40mr456421271cf.46.1798653994076; Wed, 30
 Dec 2026 10:06:34 -0800 (PST)
Date: Wed, 30 Dec 2026 18:06:18 +0000
In-Reply-To: <20261230180619.3046891-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261230180619.3046891-1-jmoroni@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230180619.3046891-3-jmoroni@google.com>
Subject: [PATCH iwl-net 2/3] i40e: Set DMA max segment size and segment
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PCI core sets a default 64K max DMA segment size and 4G segment
boundary for every device. irdma shares this PCI device with i40e and
maps user memory SG lists against it. Currently, irdma sets the max
segment size to UINT_MAX when it registers the IB device, while i40e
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
boundary mask to ULONG_MAX in i40e_probe(), before any DMA can start.
This avoids changing dma_parms while i40e is already active, and allows
the existing dma_set_max_seg_size() call to be removed from irdma once
all of the parent LAN drivers set it.

i40e does not map SG lists, so the segment boundary mask only applies
to it when a buffer is bounced through swiotlb or with some arch
specific IOMMUs.

This was identified by inspecting the other irdma parent drivers after
encountering the -EINVAL MR registration failure on idpf. Compile
tested only (W=1); not runtime tested on i40e hardware. AI was used
to assist with auditing the LAN DMA paths and drafting this commit
message.

Fixes: f4370a85d62e ("i40e: Register auxiliary devices to provide RDMA")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index ccf0df80165f..68988e1b9808 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -15619,6 +15619,9 @@ static int i40e_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		goto err_dma;
 	}
 
+	dma_set_max_seg_size(&pdev->dev, UINT_MAX);
+	dma_set_seg_boundary(&pdev->dev, ULONG_MAX);
+
 	/* set up pci connections */
 	err = pci_request_mem_regions(pdev, i40e_driver_name);
 	if (err) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

