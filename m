Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C366A606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EnGh7pWe;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VeySlh2D
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A31758222B;
	Thu, 17 Dec 2026 21:20:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0_OOYgvulUA6; Thu, 17 Dec 2026 21:20:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0C13F82223
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797542457;
	b=HLsx2HEtTRa3nRjVQ+LwFG+qO76KPvgXgooz+GHJKh5x/0I2Br5kwpf4saa11HgHW5bT
	 f8PunaBzFqh9wrAo3vL2cjd9blnFfN5GkUOiheFNBlsUr13ooLJPAgNiU+2/h+7H2Rtok
	 q5CSwD4DVWrio2LSDSPBp1fJb60JOq6EfguIbTCL6QKBMSDqpLmwT46T/Eei7oARkxebw
	 PhAQaQA+7wf72ZifIVcrYx1t91rWKhNdEqQlnyY4PmtvlruePNRVeHmtBTrvBfik1XR5g
	 Vek3MiuW8dhmlYvIFr644qqoZDM8VZYua0VWEFeHA7ShtqIpoFhx12jc2mGPJ2Pak0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542457;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PWUniVoHvqxoZAURFfbAPaqDkBglFdbznQxxUJp8sFA=;
	b=KQn668WLI+xbIDP8rpU3o6nZZ9Ucbfz1mN198RCYud3eumhmCogzcPtIccss9dtk9EWG
	 9zGgbnhLQnZRW1UEwCPAC/kwSwdHVEN3S+g7zcQfgSaM+XioM1axVr2sMb3dP0ilEjJmg
	 t2bXwcRdppkJckuHdWr6J0yDOoHyFwTm3wiacjO0ztMFnKYGXOepV+tpgB81PTzQKwnil
	 +SC0wt8cAOfBIc/BcP0UOdPzketF0EEEYNbvBgZaIcfx4Pk80dXGPLEbhuRzb/mSjL94N
	 LHlVBqsRIXtWmokHj3+Z7JRnzGRkwLG7x2cXqXSezB8jAKMC4axjznXBgGi1Esk9M6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VeySlh2D;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797542457;
	bh=PWUniVoHvqxoZAURFfbAPaqDkBglFdbznQxxUJp8sFA=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EnGh7pWeGCfr9L7GXdczwEJk79w/SWIqBLrYsd/Vzg7riVL0m0edi8gO09ce40kDr
	 YIU4C/U9vq7Paaf/40978m3fVxborjoT3exXRc+gPgi2FJEAsV8VEev3HZcX7GC/SO
	 0NHSWKmc8W6mLs3Pxma7g7ZSPdbvyeEZAPImjb21FKohHK7ofT9V3ET1V+p9ZyOMyh
	 VGg3mdcz2v+6UqSk55M08px/RFTk6/mmsl0S+D+ltZYaBhI2JthMhHYj8s5am7SK9I
	 g7QJJge9V3ZCc5rxdcfEuL7kxKdarseAv6c517M7QhxwD6EdAbuUtNOKHYqwcb6g4e
	 kzfc6zMKNvRLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C13F82223;
	Thu, 17 Dec 2026 21:20:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EB2CC6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3104282225
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vP_c74FnQ52z for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:20:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 692988220F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=VeySlh2D
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 692988220F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797542454; x=1829078454;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=PWUniVoHvqxoZAURFfbAPaqDkBglFdbznQxxUJp8sFA=;
 b=VeySlh2D7k2+Wrd9ma3XFxStr4EqY0Q3xQc4WD/b+sSLqivtsH2bLlQS
 bwaeX6M8o1kiSHzDHKvDFbnswvj/DY8c6SKQMYQE6CpF+E7wCoZZjhY1E
 XvX5X847P5d9z7YktXknh/tA4T2zviW0IbR0gmrkNbdfTg8MWRPDq2DY2
 2cPpKQxFiekoXdx86OvZZ1m89QAqWYty5WikRz/n/j0/DUoMavxqj3Wfx
 5KderXRjA5KqL94TIchakkNe9BulZu4wBpPO4NykdLeiQwdTjmi6Xu0Nx
 MqvVIYejCKba9BFfwUeTsNKCkzoUfFFKczoh+lwUXm8E3+WqLiNdCFyFs w==;
X-CSE-ConnectionGUID: /GWT5Y3FRFKsDllmaY+mmQ==
X-CSE-MsgGUID: cLLt+IrATuyQJdHNOxSxOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6690343"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6690343"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:51 -0800
X-CSE-ConnectionGUID: mz3su4XbQ9G4vTi3D7qQFA==
X-CSE-MsgGUID: 4qz4Yt0DQuaZ7AFofqsi0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17953537"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:50 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Thu, 17 Dec 2026 13:20:33 -0800
Subject: [PATCH iwl-next v7 1/8] ice: initialize SRCU first in
 ice_adapter_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-jk-e825-e830-timecounter-v7-1-b2071436060a@intel.com>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
In-Reply-To: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>, 
 Anthony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Przemyslaw Korba <przemyslaw.korba@intel.com>, 
 Grzegorz Nitka <grzegorz.nitka@intel.com>, 
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>, 
 Maciej Machnikowski <maciej.machnikowski@intel.com>, 
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
 vadim.fedorenko@linux.dev, Jacob Keller <jacob.e.keller@intel.com>
X-Mailer: b4 0.17-dev-67df5
X-Developer-Signature: v=1; a=openpgp-sha256; l=1968;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=cvHxPKG6a4kftkUu0zQJZu26rqwNY6xg1Ork3qEuqBo=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyVIK3TPfOZdm6VlGfeI/Rf/+spzR/Jd343Rgv/PD190
 etD646YdpSyMIhxMciKKbIoOISsvG48IUzrjbMczBxWJpAhDFycAjARsXMM/3TrHk/hn7x60oIW
 qcRdjWk7ig5OmjI5clXXLb27jS9YHOsZGSY/sDTKLVmTI8ESH6nywa7/0qJ8h+tflt7ZsVZx7hz
 dW3wA
X-Developer-Key: i=jacob.e.keller@intel.com; a=openpgp;
 fpr=204054A9D73390562AEC431E6A965D3E6F0F28E8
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The init_srcu_struct() call si the only initialization that can fail during
ice_adapter_init(). This call was moved from the top of ice_adapter_init()
to the bottom by commit 6381ef1b1338 ("ice: use shared devlink to store
ice_adapters instead of custom xarray") when the logic was refactored to
integrate with devlink.

The move did not introduce any new teardown logic on failure. If
init_srcu_struct() fails, then the driver will not call mutex_destroy(). In
practice this is not a major problem, since destroying mutexes is a no-op
except on kernels with CONFIG_DEBUG_MUTEXES enabled. However, the original
logic did initialize the SRCU first and it is good practice to properly
teardown mutexes to ensure CONFIG_DEBUG_MUTEXES works as intended.
Additionally, future changes to the adapter structure may add objects which
really *do* need their teardown handled properly.

Restore the original ordering.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_adapter.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
index 8814d2c25683..7ede9933a1ee 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.c
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
@@ -40,6 +40,11 @@ static int ice_adapter_init(void *priv, void *init_param)
 {
 	struct ice_adapter *adapter = priv;
 	struct devlink *devlink;
+	int err;
+
+	err = init_srcu_struct(&adapter->ports.srcu);
+	if (err)
+		return err;
 
 	devlink = shd_priv_to_devlink(adapter);
 	adapter->devlink = devlink;
@@ -54,7 +59,7 @@ static int ice_adapter_init(void *priv, void *init_param)
 	INIT_LIST_HEAD(&adapter->ports.list);
 	mutex_init(&adapter->ptp_lock);
 
-	return init_srcu_struct(&adapter->ports.srcu);
+	return 0;
 }
 
 static void ice_adapter_fini(void *priv)

-- 
2.56.1.663.g77904e546de3

