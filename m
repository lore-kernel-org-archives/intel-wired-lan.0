Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA2D606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 16:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=SfZ12y+v;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pyQWSsc9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC53E4051F;
	Wed,  9 Dec 2026 16:21:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vKexxgQLSeJW; Wed,  9 Dec 2026 16:21:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4879040525
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833301;
	b=FQ2yE1WdC5kyMKi53bj6njLPTNzV8HcU7pmOYFuoixH8qCOgWRAgffh7i05pmcDLd1sC
	 goF+2gIBKrT3xpuuPaVMWM/N9SfqnU6vFhK6nSXm4m3yf+8fQYV2PevobSTx5GVWFYYQi
	 OfHMxm+ErDnfpmZtjhF5mOsgc74K3IqecvGoVtdKOI/lx0O83eX9YOvvugJFgkBXAbL9y
	 s66NnFmEwnVQDBAaU9Zve0u+QdYOrzNhje5Qs8KBq8XmYtA5KpeVdrsOZ3NSYvXo3j3Dy
	 Y5kGqxTcM+l/REBy3FwsfnIfRZ62ZBDeFE5AWpBLiUqsYqW9MK4l6/Kg3Dg1RugANbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833301;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:Mime-Version:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ik9oF3haI1pFAywnHnOrgW3yxEIclrJFZpojQKdC8Xc=;
	b=TLPssRHq9xFhK4KamF4TAgpq61cWwjZOacLHcIIdR9E5Lk+79ICv2CKSVPMXc7mmV1bL
	 G+/dZk12qXPSl+qV1R/coQDgenrUPhOYl6gQnVz/DjY5UTmBUqo47UafcVifo9Onvk+y3
	 5ycHodB0fS+N/oMOiryhXF/N3e+INivax0mVGTP1pyGNifarzVXRqQk79vkV6HELnEgQj
	 qHzNVtBlutdtKyX5QhKXo/14jFehi0muMlfeeNKTghaMz1eASVXEo2WgU1b8kP02u3mLd
	 MRpBLzS7qKzJQcY2J2iMvgn32+iSfqq5r2p5eFP4Ilv3PV4NjC+wFH6PPC+m2Mk/zmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796833301;
	bh=ik9oF3haI1pFAywnHnOrgW3yxEIclrJFZpojQKdC8Xc=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SfZ12y+vHI1TuzKVHOmjSm/Xe9aVXN9zNCwXYkI94Odfy6t5UtxyKCZn1MErKd4Ge
	 SxrJ4eAAxpQIy8n5E6CSgIrzv5ZF3uLgu0CFR07FJiknjQRkOvpHyRdVxkkWUXGczW
	 IqdEg4OqUu0iD2S8R13leEcY87RgJhHYf/V9j+6/SiioqfUgYXtXbgezLpdXtR3lT2
	 taloPwd+eWneBGrThsfw1DgDJO1nWkhYu8Sd8S2LwNvfjEF4zTZP85EpUtfaVBkirF
	 iasD5LPwwIpHcrTxkdedchvP7g7dKVqt49AnhWO7s2yK4YbzyX+9AStRVF6t5UwlX+
	 YhJwEpT3aTetA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4879040525;
	Wed,  9 Dec 2026 16:21:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 79C561BF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5CB4280879
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OcZfRZwH0O8H for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 03:05:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8989D8084F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::745"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::745; helo=mail-qk1-x745.google.com;
 envelope-from=3emuyawckd8uuxz2zytrzzrwp.nzxty4pw-7t2po-wlywt343.z35z3w.z2r@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=pyQWSsc9
Received: from mail-qk1-x745.google.com (mail-qk1-x745.google.com
 [IPv6:2607:f8b0:4864:20::745])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8989D8084F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:30 +0000 (UTC)
Received: by mail-qk1-x745.google.com with SMTP id
 af79cd13be357-93f26dd2165so63267885a.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 08 Dec 2026 19:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796785529; x=1797390329; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ik9oF3haI1pFAywnHnOrgW3yxEIclrJFZpojQKdC8Xc=;
 b=pyQWSsc9bZiCcWP1SOgRirbgog+W1WpBcnOncogtibzLxzXIr98rrKxepAicZdR1cJ
 4k/S6TPVLa6s9cM/ysT/2YgjN+uL+OYq4ker07MRYoYAdis9hgut4qG3rPB86bXPjb3G
 V8zR2Lmm+6pVhqyQCfrO0STZlBmg2eJTEoICHTTMvldc6wRzdwHOvk3w/VWfabjrkEYh
 l7Mq1LWEMgGdPJ5renU99vwf82bkLM0rYhwmBs4qKAoltC8eQ2YR68HssbQIY14+gCPL
 h2dm3UjatCQGY+lUBo0aNubMgZ2uiaqMKutxFvp3U0Vniapx/PiSahuSMochTMHyb4ku
 33YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796785529; x=1797390329;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ik9oF3haI1pFAywnHnOrgW3yxEIclrJFZpojQKdC8Xc=;
 b=olrS1FKMlVXWNUOMDc6d4ZEwOW7ic13LKR8hLsPb3Mg8GJJpAend6U33LJwO+tWQ+S
 oLhZOvz2ol6r4UF07pK/0XdNqHpCCBXGKfu1aUBoMsNT1/OHbsFX/SpkM4lxnJybXfBb
 DP4+lXSNhT6x/PJi5BnO3GdbyPI1X2sMbYCKFVxgIATNXwee9P8R7RezcPbe5w4P4VVb
 O+lzntHaSl4+URYzjAjXGYU16PlN+Ohhktkh/wD/OWP6YJXrI9jEZoKWWorT1ezOasde
 bcNNDzWBRMy0Y/7JOBTw2vMq9d8n0wHb0tDwkYTEK8mTd1GFLWZzqw7sw2J8umtSQwLH
 j8Zg==
X-Gm-Message-State: APuU4Z9T9BvRC7qJCOSM0IAak4PI6SDkFJXV8ISBzXLR1vlDhyv0+GN4
 gwH0toig9KpLMkEU+RplSLV3Wj1OXTg16TxFRzMzxWKXImVLmSNkJM4yjLfNnPDFOrgJ2ZZFXmt
 yDzZRz0Gy4CBLb8qbt4JneDpAbMpbwt+63AEonLq4piR8xNR2jSJXox+KxnVEkc3h1iftSB6E1M
 lhk3I+co/RH3zl8HuHHIylafiqXt85YSstXw5JHLb9SrcT0GmPPs05wUM=
X-Received: from qkbay7.prod.google.com ([2002:a05:620a:1787:b0:93e:56ae:e177])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:a881:10b0:93e:f931:a886
 with SMTP id af79cd13be357-94ac2e6abf1mr187571285a.57.1796785528767; Tue, 08
 Dec 2026 19:05:28 -0800 (PST)
Date: Wed,  9 Dec 2026 03:05:19 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030522.1257086-1-jmoroni@google.com>
Subject: [PATCH iwl-net 0/3] idpf, RDMA/irdma: Wait for device reset before
 releasing memory
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
 tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
 joshua.a.hay@intel.com, madhu.chittim@intel.com, mustafa.ismail@intel.com, 
 Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:21:40 +0000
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When irdma requests a function reset (for example, after a CQP
timeout), idpf removes the RDMA aux devices before it triggers the
HW reset. irdma rejects all CQP commands once a reset is pending,
so the destroy calls made during device removal either fail, which
leaks pinned pages, or free memory that the hardware may still be
using.

Patch 1 changes idpf to trigger the reset and wait for it to
complete before the core is deinitialized, and adds an AFTER_RESET
event to notify irdma once the hardware has been reset.

Patches 2 and 3 use the event in irdma:
 - Patch 2 waits for it when a destroy command fails because of a
   reset, so that memory is only released after the hardware has
   stopped.
 - Patch 3 does the same when a dma-buf revoke fails.

Patches 2 and 3 depend on the event added in patch 1, so I think it
makes sense for the whole series to go through iwl-net, but please
let me know if another approach is preferred.

The wait only applies to idpf. ice and i40e do not send the event
and are unchanged by this series. They will be addressed
separately.

Testing:
 - Tested on an idpf VF (GEN3 HW) with resets requested through a
   debug hook that simulates a CQP timeout, with the whole series
   applied. The details are in each patch.

Jacob Moroni (3):
  idpf: reset the device before removing the RDMA aux devices
  RDMA/irdma: Wait for reset completion before releasing memory
  RDMA/irdma: Wait for the reset when a dma-buf revoke fails

 drivers/infiniband/hw/irdma/hw.c           |  2 +
 drivers/infiniband/hw/irdma/ig3rdma_if.c   |  6 ++
 drivers/infiniband/hw/irdma/main.h         |  6 ++
 drivers/infiniband/hw/irdma/utils.c        | 74 +++++++++++++++++++++-
 drivers/infiniband/hw/irdma/verbs.c        |  1 +
 drivers/net/ethernet/intel/idpf/idpf.h     |  3 +-
 drivers/net/ethernet/intel/idpf/idpf_idc.c |  5 +-
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 22 +++++--
 include/linux/net/intel/iidc_rdma.h        |  1 +
 9 files changed, 108 insertions(+), 12 deletions(-)


base-commit: 7ad4176ddca210b59bed4534a05e3b6aff6728ce
-- 
2.56.1.987.g2ec0ab4260-goog

