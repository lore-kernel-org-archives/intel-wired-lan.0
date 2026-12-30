Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C77606A686
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 18:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XXtEOVDh;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aEPzkXDw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 054564051A;
	Wed, 30 Dec 2026 18:06:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pnexod1XTL9x; Wed, 30 Dec 2026 18:06:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 33F0B40536
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798653990;
	b=azvnZhiO6aTl22XGh01tlzNiltUNw0RcVk4M7VQSloJRXtIOsTFFioszFmCM4OPyNGD9
	 DNMYa3LHN+Vh8y9y5/A9mUPe+mLRgzinmFfme1G9XLcUer88Pk9F63nTX3mxQsFSPXA10
	 P2SC3PeLZ1oTgXzZpJbPMvTNMoJVdHMfgofc7XbWPLoKtfxrTCO47uGKXJTp4xY5iun/b
	 V/64L545WnXd4XdZanGxhWB3q5Ttzgmmf7nO5WTN+/Uf4cgFLMEHCK3F5P3/RpqL8n7W2
	 3F7eXaydkegFDg2b1ZPh6zTy3m9aemAbxWbNhVdCFisGIlIKhF7lvg5taei26RX3S8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798653990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:Mime-Version:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HAAWyJEO1G5QI4gIG186eE71tMibi4ddRlCOq+MTobs=;
	b=coV9heNUN9RHJ1g3/LUV8kMwOf0a1RbktBbqa+ztnUle6sVrIupaiOXFX1w4GSyjTuJp
	 0MKCtseSENO0hW2gd7K+y82LeKvhGWpmnA8Fq3HzDvQ0CC1c7DwOrkwPnG+DMNgI2m7t0
	 +T6VrA4KxoB781sYXZq5z2bhQMfqc44/I1z+rU9Kbw8iq3qPvvFsGqwCVqmQm1+Yxmr88
	 dAt/GxTchFGjj7zFvo1mj1tYaC/uXBh5sEBnMnYqQaKebeQHopomwGp4qaf5+h6/M3hCF
	 T6ITUQSKzFjKVWIYfMwq5YdiQSncayFdFRFx+24c0uGDV/66GHhZoKgGavNWe4phFKQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aEPzkXDw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798653990;
	bh=HAAWyJEO1G5QI4gIG186eE71tMibi4ddRlCOq+MTobs=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XXtEOVDhBJWMkCokl0Wrd5ZhdNsJADuCvLgtkc7ijawlaIuMItFqUUTaaludDMXOB
	 KKmtXD3ZtkrN6xj+kDthSSRP8aAHRNIfWxwDXT8H2sn0QDWJm6pgRof3Xmkp8qbyNr
	 au/zWU8EqEzyj4Su3fNKEdILyvrnrWPbesZSrHienA7AsnP5ckkXWgzGH3+uTkaMkm
	 4SIYdnxcxi/NqG3zLCOse/H58oQJgiIf4sm8Pc4o0rrSSj03Rz44kafVm+32nsZMtp
	 liki92hoWUGsR3QCW5VpimmNrZEo3hzupOY9G3iajLWG5Z6Nn8cUncpeLTtZ4dAK+v
	 /QTSR+5R1x0rQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33F0B40536;
	Wed, 30 Dec 2026 18:06:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CE97BD7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CC43A4051A
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Eq_d23SxkvEV for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 18:06:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DA29540585
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::845"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::845; helo=mail-qt1-x845.google.com;
 envelope-from=3iug1awckd-yruwzwvqowwotm.kwuqvbmt-eqzml-tivtqaba.wacwat.wzo@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=aEPzkXDw
Received: from mail-qt1-x845.google.com (mail-qt1-x845.google.com
 [IPv6:2607:f8b0:4864:20::845])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DA29540585
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:27 +0000 (UTC)
Received: by mail-qt1-x845.google.com with SMTP id
 d75a77b69052e-55eae7c48b3so107570661cf.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 10:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798653986; x=1799258786; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HAAWyJEO1G5QI4gIG186eE71tMibi4ddRlCOq+MTobs=;
 b=aEPzkXDwoyf7zGdDKxlTyQXnqCiKw/H+EQh3pG7NKE0k2fr1VyALO6WEUP7tWY/c/+
 X5PMBOkVnSlJmJ+8ruqEgBkOE8Z2NLlrSith3j8UffW0Fun0IZBPyd2ek9RWFQQwyxfj
 um35tkGkqskfGdEo2QlKQVVbat2XZiKnlGb3yaOl8//H04L5skdx59ZUVCDYN2s6sZwJ
 bDNUbuZnwMkyO3hnlnfrP3Gxj+s2atdkjCHJRnP9E/yTeRNZm0Ge6iiKppJvwUmtICgO
 le9NXrBQlveLZ95FJUgG+BdcS6DwKmV9TyJpnFJuaCfiu+IpGaMD/oao5vYZUd8cbyx3
 7LCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653986; x=1799258786;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HAAWyJEO1G5QI4gIG186eE71tMibi4ddRlCOq+MTobs=;
 b=TQj/rBDCl2zsmxCuH5HGaM2rRC0ttNOS0AwMvYL6q1cz011qkn7FuOSTpz+9/NyZNq
 VG3p00F+TVQw/DnRtOPm/tFlfcYFD813vG3MxG3SbJGqYVr1ozri++VYNFUlqD8+rnAD
 m+5Qz+k5VY1ui8By7wsO00S8Hig2M/HbMEY3c1QTu5P0+/rrPw7KS6T9ov+aqd3yn7F0
 oEX00TqfoSZZyU+lcvPiWSLwVCQLnjtB2ewsg2rR3EuEe832Mtm/0N4QPhgkxzb9ekCy
 AlFD3tUb3XODSiFCe6Zw1esELtS/oI6a40jFngl6JsrC6HPb4I1cmsOpM0kW7ZXIpMFj
 6CAA==
X-Gm-Message-State: AB4q+uG5i2f3zX6XHwTol9gSJOYRmAaGKaeReHf8HHhCtfS7GTSfLoUK
 Br114qceednvkn5U/g/HUdwcA5mh9cLUUlL6mc9NFuVjpIJ8/Oc7s+FTv7WLrReccBslSCXQZdg
 K06Za/oREB7U4Q6LOofQtKscDXBYdFI7S8sYqGqLhRSq9JIleYhNNzvAcySfCQfDlXjQ5QLMTJ/
 YSzvCRktygHfmm9bYH2Sz9HksFc9L0ChY8ID8YZ2FQskjDLdM32h9kByc=
X-Received: from qtbk13-n1.prod.google.com
 ([2002:a05:622b:4d:10b0:530:ea7d:fe41])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5a41:0:b0:560:70d0:99a5
 with SMTP id d75a77b69052e-5608f42f253mr446766741cf.5.1798653985338; Wed, 30
 Dec 2026 10:06:25 -0800 (PST)
Date: Wed, 30 Dec 2026 18:06:16 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230180619.3046891-1-jmoroni@google.com>
Subject: [PATCH iwl-net 0/3] ice/i40e/idpf: Set DMA max segment size and
 segment boundary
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

irdma shares the parent PCI device with ice, i40e, and idpf and maps
user memory SG lists against it. Right now irdma sets the max DMA
segment size to UINT_MAX when registering the IB device and leaves the
segment boundary mask at the PCI core's 4G default.

Behind a translating IOMMU, the 4G boundary causes iommu_dma_map_sg()
to pad segments so none crosses a 4G aligned address. With segments of
almost 4G, the padded length can overflow the 32 bit SG length and fail
MR registration with -EINVAL, or leave IOVA gaps that prevent
contiguous MRs from avoiding PBLEs.

I originally sent a patch to set dma_set_seg_boundary() in irdma [1],
but the feedback was that both dma_set_max_seg_size() and
dma_set_seg_boundary() should be set in the parent PCI drivers during
probe instead, before any DMA starts.

This series sets both in ice, i40e, and idpf. Once these land, I will
send a separate patch to remove dma_set_max_seg_size() from irdma.

None of ice, i40e, or idpf map SG lists, so changing the segment
boundary mask only affects LAN paths when a buffer is bounced through
swiotlb or with some arch specific IOMMUs.

Testing: the idpf change was backported to a 6.18-based kernel and
verified on an arm64 system with SMMUv3, where it fixed the 32 GiB
RDMA MR registration -EINVAL failure and ran multi-flow TCP traffic
over strict translating SMMUv3 domains with no DMA or IOMMU errors.
All three patches were compile tested (W=1) on iwl-net; ice and
i40e were not runtime tested on hardware.

AI was used to assist with auditing the LAN DMA paths, drafting
the commit messages and cover letter, and running the backport
verification.

[1] https://lore.kernel.org/linux-rdma/20261229170456.303187-1-jmoroni@google.com/

Jacob Moroni (3):
  ice: Set DMA max segment size and segment boundary
  i40e: Set DMA max segment size and segment boundary
  idpf: Set DMA max segment size and segment boundary

 drivers/net/ethernet/intel/i40e/i40e_main.c | 3 +++
 drivers/net/ethernet/intel/ice/ice_main.c   | 3 +++
 drivers/net/ethernet/intel/idpf/idpf_main.c | 3 +++
 3 files changed, 9 insertions(+)


base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
-- 
2.98.0.rc2.307.g244b56dba8-goog
