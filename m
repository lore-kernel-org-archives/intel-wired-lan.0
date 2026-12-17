Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B8F606A320
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 01:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7gJ0SsyD;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hFI0uooP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0E7DD60B56;
	Thu, 17 Dec 2026 01:13:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EMdhR6mba-M5; Thu, 17 Dec 2026 01:13:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 52EA060B49
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797470014;
	b=duZhYLgBdwzP4i90S8lMcexXWnDNApggECUr+i2BbPt0TYW2mhnSMZc6jHMZxn8zHuYc
	 GMlqGcuvoznlcQpMcgvOX/+9qs8q6PK+0IMO9ira9T1CMvsIpd/ccgffu/QrLZisK1umu
	 Jc9UukOg8QSVwu2njfIKv3fDgu0hxVnpDxZpPDAqF7oYNMQqvW/JANMForw6RpWq4G67v
	 WXb9ssItMKLZfDRiuWr1qWtIt+yQ+wIuFir1wA45H4S6UOUBvmmX3wSBnGDjzDyaHH+YZ
	 HOOPE3k1d/Rk3ZJPHO6qVYn/+YEYGMl89PvgEOj1EMnJz+SPGhelEEPhbl88VQbA3VQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797470014;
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
	b=TAgNCBnFA6b3+cQDWf6212vaMw97ExCGRgSANTYisj7sp/HhO7al7pyWFQrbery8yrcL
	 mcR5nbWg64DDnJ92Tq9wEDHd2D2M51L0qZJvSb2HH+0SfpvTh3Z1Fx7t1LgOIIw9I8Dey
	 ior3j5kcCjPCwCsPU/uBbF2wJBB87r1742e8oX9oOfTze4RLMkomhvsM/SwZqKDvLG5mc
	 Nj0aySYN07X2OddgTCPHdX5fEtFwwdFdmGTLlyJKH4Dy+AA/6ysMCCERr0mrmHtxUM4Ou
	 BEN9BTLA+0/MvlcklQz62Gvcmi3IPeBNGDXX5t4BDzNYmlt1fyHI2R9qiFPFs/JSsVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797470014;
	bh=PWUniVoHvqxoZAURFfbAPaqDkBglFdbznQxxUJp8sFA=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7gJ0SsyDuFfSIAfDv2orN7mnAAKFbn04KOdNRzTouPkmeIGH+3wJd0/Go+UUsfRE2
	 Fzrfm03IRazCNCImWMz5/8q+o4lbOsTzErVXet/jV+8iHSD0mj7UcffaRL7iriW/0i
	 I/CAYXwamw+u5lNoP+J8U/ovpfWckXE4WwZmlWjh4ZQpfMIfOgJUZQMJBV3VLzQTwy
	 Se6NQsg+TCsfEtYVrlb7XE4wUhMGsuBDrD2jZLL9ONNVe4YNJx3PZEQiQBdROMshRV
	 dGuhD2LPIzp3vPwntoZc7PiBmyVccZBFNv3LbsNmMkEYUFUDMqF/xC+p15fAaEmr5W
	 T8iH1B8SlZKow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52EA060B49;
	Thu, 17 Dec 2026 01:13:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C9E12FB
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 79B0F40E59
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8gdTRrvPknYB for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 01:13:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B3B0740E22
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=hFI0uooP
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B3B0740E22
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797470011; x=1829006011;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=PWUniVoHvqxoZAURFfbAPaqDkBglFdbznQxxUJp8sFA=;
 b=hFI0uooPzcQn9og59LXTNUmIefgKLltuutQsJoIygw9uojXMm/vtUizi
 h0dc7Tt+OKT1xHm9RuI3TsmNFulrpKVt8NJq3VSpFgOQxZRFoCbwwcSJt
 +TZXKvCxiL66mKv7PwkYMMqqhkV3yLLfd+T38WJwJ7Hs0jhZA8h+RyzOD
 Apmj3N14vRruBMcRbf82HljnZVMohb3smSPzwTYFj5JjZXXGqgTEtKHBl
 rNDA35ALAU7lxliBtwc8ldal+ebr5dhLZNL4VIxrCBx8XtcUqi39TK8Qk
 wW4Z/SJgV7iBKndQkbwnvoBdchtSrWuXwLq1getrAzc4gUfuKkQ9IHx9L w==;
X-CSE-ConnectionGUID: qxTbuCPCTR2c+uA4QmmSxg==
X-CSE-MsgGUID: cmXlc4M9R56milTMxtLXmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6497400"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6497400"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 17:13:29 -0800
X-CSE-ConnectionGUID: oyo5H6LkTSe0d0ZpN98z2w==
X-CSE-MsgGUID: bS3prsFdS3yZmAgZaXuycw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17572103"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 17:13:29 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Wed, 16 Dec 2026 17:12:57 -0800
Subject: [PATCH iwl-next v6 1/6] ice: initialize SRCU first in
 ice_adapter_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-jk-e825-e830-timecounter-v6-1-0ec1a718cb8a@intel.com>
References: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
In-Reply-To: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>, 
 Anthony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Przemyslaw Korba <przemyslaw.korba@intel.com>, 
 Grzegorz Nitka <grzegorz.nitka@intel.com>, 
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>, 
 Maciej Machnikowski <maciej.machnikowski@intel.com>, 
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>
X-Mailer: b4 0.17-dev-67df5
X-Developer-Signature: v=1; a=openpgp-sha256; l=1968;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=cvHxPKG6a4kftkUu0zQJZu26rqwNY6xg1Ork3qEuqBo=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmxlc4Pn1mctdkjNPCvff+OU8wH51nn1Wf5R28Icdh22+
 zK3acrFjlIWBjEuBlkxRRYFh5CV140nhGm9cZaDmcPKBDKEgYtTACaiIMjwvyzK8NzK01Hid5xl
 Y+Pnf/ilw7dPKS5jb8qdc7+UltVmhDEybO0Tyv4b+Gzn9E0T8qO1hROvCF5K9Oo8WfTsoMDPCNW
 PrAA=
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

