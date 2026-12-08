Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBABB606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=42wdMd1B;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZsWJPW6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0F97605B0;
	Tue,  8 Dec 2026 23:08:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gyfhbaLICheF; Tue,  8 Dec 2026 23:08:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB9FC60ABF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771299;
	b=cUUAHO4xDOP+hb5IWicmD+IShoMkrgqfa7m1qYCN3Ej2uHAgWUiYNgPB6bW+RuKmV1x4
	 DP13J4hjZCUTTgoQxDAOc1CuyLf2k68oD9Cpap2vO1vKV2r+xJ4wj6qBrEjDS0IBPimtQ
	 wBhV9y5IbRsVhno5+VPCmGLTlJ57doA7ssp+3ZefrO3VWL/6exUDKlQcwMuBYEKaDngTx
	 ieDix042vXwgeqBSNs5+oj/cJVPFfu1SJU5E4kBr0ehAFCG4/CXFCKgpMDO/3OZ2fCv0I
	 IIOBAEw0xY5kKTZsv6p8MURI/Q63YXpd4sUNbRQlgEdsyHkGTAJyyNmAQGyTyUiC7VQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=G5siJGlJrEdsTjGlHQkupsF3pTaA0ZTKDdgZ9D4hWDQ=;
	b=d6T6XJunZOsO4m9LyOB8XG5rHiBHgdFP4W8YDkKEbaW+Dybcqt4+DTEYnVAta2FLdQYL
	 34wP82flApeneAigDb5cVDLopuD+Y7gJy3KUd7DUB5ROlp9nxSPFO51yCVB6Ue4lutZHX
	 E9id/tD68gNAJuIjlsljLl3wNJOtqcLPurgxKPNWyL/61meKMbH2PYFxHLswG4i8U7GeE
	 9E1WpVvT1m9WB7EqgYXR6vN+lNWZtnGUbs7mFQR/QYOUcSN/pFt5Dixc+uJKm/e87LdgY
	 TN7OR4H7GcFHBMsQ4VywlqxIt/HaXvdUpE/ardA4Rty8loYRg597H0R4Oi59lUF1ltw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZsWJPW6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796771299;
	bh=G5siJGlJrEdsTjGlHQkupsF3pTaA0ZTKDdgZ9D4hWDQ=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=42wdMd1BogAWAwcspYjuAAr8gq8KZD4BioU+Z+gM18WLpGeBoELRFQSJYdUsvMmAN
	 aHgAhbjZN13er4WwS3altgneyLf2wEaiVaLDhnwlypG3zRXOmBN29G+lbFsRWGlT8X
	 u8teMI3WgAyyEd4PJesD1daAm6TT7/ouU8n0HOTTfwn71j9S10QRMx3+Nxc2ZSPhM4
	 56hgxMN4pj9mNVMfCHC+hZQIroI0sBRlkSDm8FhSd4uV2fJ4B+W5ZNj/Wdyd+0o6Dx
	 0lqt0VDfUfeMpmTnJqcldW5AQ1zfZJT4Pkuupxhwy475HdRoDoyxkcd++0ZeaD8mA6
	 HCRpraGPMZgkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB9FC60ABF;
	Tue,  8 Dec 2026 23:08:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F1B1F1BF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 23:08:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E348560AC7
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 23:08:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 875fS98-lNLl for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 23:08:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B59B5605B0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=joshua.a.hay@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=QZsWJPW6
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B59B5605B0
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 23:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796771298; x=1828307298;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=G5siJGlJrEdsTjGlHQkupsF3pTaA0ZTKDdgZ9D4hWDQ=;
 b=QZsWJPW67CiAXQMYM+XyTCbuEe43B0l8KnYsCXlJrJqNCHtiw4c3lksx
 xQ8PpBJXb1XvuJZzdoj8s7oI6Q1a+uxenv49S1jYrW1YGBifXiH3O4HqL
 bp/rkoPFnM3dmlKTjdxh4OKrbq4SSFz/JO5sh/FJecXi4VOt4Z3j9uuc2
 zatZpO+iEX4Zbjme8n4LBX8u/VpP0l9L2xCQNRiSllO/KjNaYwYncGdEL
 3rBUSsXp9eRjDM9wHCLPzCMbSvTeuGJVtswMzvxwOUUsufO/Etk2mDRQN
 /JkPJr0LxYw60r7OgLQG+WMnucIBVRPA4ODwskBt6aq00JtQD3l0PnTRT A==;
X-CSE-ConnectionGUID: DAPZ1+R8QAGJ3GCDRJvAdA==
X-CSE-MsgGUID: O0gm0aFTQ+a+np1wf7/WrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5655142"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5655142"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 15:08:16 -0800
X-CSE-ConnectionGUID: VosWWNrRQka2cFgYt/OZAQ==
X-CSE-MsgGUID: qlqsSEJqQk6zkAdbsJEelw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15222514"
Received: from dcskidmo-m40-v2.jf.intel.com ([10.166.80.33])
 by fmviesa008.fm.intel.com with ESMTP; 08 Dec 2026 15:08:16 -0800
From: Joshua Hay <joshua.a.hay@intel.com>
To: intel-wired-lan@lists.osuosl.org
Subject: [PATCH iwl-net v2 0/2] idpf: fix vector exhaustion and hardcoded
 queue limits
Date: Tue,  8 Dec 2026 15:06:30 -0800
Message-ID: <20261208230632.335262-1-joshua.a.hay@intel.com>
X-Mailer: git-send-email 2.49.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When idpf is loaded on a high core count system, interface bring up
might fail either because of vector exhaustion or because the driver is 
trying to manage more queues than it was hardcoded to handle.  This
series increases the minimum vector requirement and gracefully fails if
not enough vectors are available. It also removes hardcoded queue limits
and uses the values provided by the firmware.

The first patch addresses an issue where the first vport to come up can
hog all of the vectors. Previously, one vector was left for the
remaining default vports, but the NOIRQ vector was not accounted for.
It would grab the last vector and leave none for the data queues,
resulting in a divide by zero when the driver tried to calculate how
many queues per vector.

The second patch addresses an issue where either the
netif_get_num_default_rss_queues returns more than or the user requests
more than than hardcoded limit (assuming control plan also provided more
vectors). The queue register and ID arrays were capped at 256, meaning
the extra queues would not be configured with their registers and IDs
properly, thus failing initialization.

v2:
- Patch 1: Preserve the LAN vector minimum when reserving RDMA vectors.
- Patch 2: Add cacheline group macros to keep num_completions_pending on
  separate cachelines.

v1: https://lore.kernel.org/intel-wired-lan/20261207194411.262917-1-joshua.a.hay@intel.com/T/#t

Joshua Hay (2):
  idpf: bump req minimum vectors and fail gracefully if not available
  idpf: remove hardcoded max queue limits

 drivers/net/ethernet/intel/idpf/idpf_lib.c    | 16 +++--
 drivers/net/ethernet/intel/idpf/idpf_txrx.c   | 26 ++++++++
 drivers/net/ethernet/intel/idpf/idpf_txrx.h   | 15 ++---
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   | 60 +++++++++++++++----
 4 files changed, 93 insertions(+), 24 deletions(-)

-- 
2.49.0

