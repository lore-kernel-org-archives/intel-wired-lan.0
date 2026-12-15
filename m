Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AD0606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 00:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1t2uuoEy;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DzMny68k
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 858A960A73;
	Tue, 15 Dec 2026 00:21:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8PEkr2YR7fnM; Tue, 15 Dec 2026 00:21:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CBF56608E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797294103;
	b=gKNkwzQQ2oS/Wh+SSGJsfZRahRDDT0M/M7Blh+AHJlCKUhbay90NjKabdi58dH43xZmF
	 gmZ30v+lX4Isx5qXimDIbJapGEIcXL6xtdTqEhgsHAir7nk8B/juTapIQuaqo5QtQt8ri
	 x9ZFkA7ZWFdNl+wjKt1zGHVAVU2RyabPF10sQvnvHRSEjtO4NNbbuBrsd8aHMkFAviFow
	 6cCqeqilrtWedBjF0XW2dJAUUyk/XWfee6sLrAbZxWYlB1vNLqeIa3Kek6ahyMxGs2Ti6
	 H2SIXpXWlRxUKIsTXT6ZLtHZBl5Pib3b0WPEwmRxnHVtUSmqwQ/4AwcHWgRVxDQZUfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797294103;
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
	b=QrycXyAinddgb9MhytpE21mXIzjLmUs+hGqg3emMP5HEmzgG1jv/FLxe7GO7UxR/y8vt
	 nrGz68Zp8HH9nyeiitIyKPdF5aFr24GYhV39KcWGp+GlBkJkrN7P0+wcUeihZO0eIxqpO
	 wrJEN6B/JfWd6HrH3wJwUtNU3Qsu4WreTQIbUiOaTHV9iWTUqaZFA/RpOqNoc7ob8s/Vz
	 leSTZMeWIl67XkHPQbGfyi/Sha40E2EhV1ARkUuIHWMHJoO+XFTYKPKdK3YrQBs8hB++d
	 CP69yH5gPsBm6u5WXacM3dy05Pvoost4Hcg2oBPLT3HCF1IjK2jbsOYgslUp/he5LZg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797294103;
	bh=PWUniVoHvqxoZAURFfbAPaqDkBglFdbznQxxUJp8sFA=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1t2uuoEyt2LpPGLjp4FK8E+TfZETyQGz/DdUD0z73eAJA4iO1J6JOZbrgfzb9/CUu
	 SgiWi8qd72dUnc/QWgYdWyrKltQGGP69e79JCXwkG2vs5cQOMaL6s++D0jSM6OFHd3
	 A4mwQ1OFq5ZA6wIgz2y7yzjDAfufMBWyqA/GdhYfHFiF06mCBkJLSN+XxWvLcaQErS
	 TO2PXSs1b1LoN/4s4UnObkKIClCtR15p8Z7c6ZxkYYqERCzr8rO7RAapB1CvBqpxCn
	 LoFZLWOeucmnESXEbveo3r49c5iFaBlZSi6BTgSwYZLJDqoRN2tnSd99lED86QcDSP
	 Q5BrNwERf1TTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CBF56608E0;
	Tue, 15 Dec 2026 00:21:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 975091E3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8895D400EA
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 033xoBbKhNOr for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 00:21:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9531040068
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=DzMny68k
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9531040068
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797294102; x=1828830102;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=PWUniVoHvqxoZAURFfbAPaqDkBglFdbznQxxUJp8sFA=;
 b=DzMny68k7roIIE+er2dRQdJNSMJV8kBh0pp2Q3ujQ3FqQTfvZSgSxgvC
 t466HBgXKwGZ896fR4eTh4f2Qh+vUpnSM2BG9r1iCYRqhwJ3Hl2qfhFMx
 KtNYOsBJLMrALX+RtBggwwH+UdHUZU6lGjlAquZJgFHgemuvtC0EoWXZ3
 JyUhyvVleHvcM2v2hn86ExKAl6aiySI2PgLxsrA3pLGhWGEhtdMoLq8gG
 +Gg50Cwdrpez/ONMiCqb8IsRN+qru0kNzMqDlC5nFv4bORf/rx071rzVG
 KsxONZ6XJTSnCnX+mazGksYjFYlgbckaDTZA1Y3oegKDtx8qwMxImF7SR g==;
X-CSE-ConnectionGUID: LgSHtq/2Sb6wpjUlRl24uA==
X-CSE-MsgGUID: 5/c4yVUhTK+MEll1WuZMPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6190675"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6190675"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 16:21:40 -0800
X-CSE-ConnectionGUID: UrYS1dyiReKRCtpk51hgUQ==
X-CSE-MsgGUID: dO3M2IU3TR2zSbzooDokVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16898043"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 16:21:40 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Mon, 14 Dec 2026 16:20:48 -0800
Subject: [PATCH iwl-next v5 1/5] ice: initialize SRCU first in
 ice_adapter_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-jk-e825-e830-timecounter-v5-1-04afed17f504@intel.com>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
In-Reply-To: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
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
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyF9t9fGt7wl4TEpO/PyNh+2NE9QPHX782ud49utnNzF
 SrSOerUUcrCIMbFICumyKLgELLyuvGEMK03znIwc1iZQIYwcHEKwERefmP4Hzrn4dXIKB+pjzop
 PmIGGm9WPAz/2rn0ptn7DaFmW7cu/MbIcLckfPO6rvnhG8/czg8SO1m57IgXN/MJo+/z7yrLmpm
 7sgAA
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

