Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD38606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 01:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cd/TDILk;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ru7O2g49
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3313F820C5;
	Thu, 17 Dec 2026 01:13:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id POI3rf6P4cNB; Thu, 17 Dec 2026 01:13:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2247D820C1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797470015;
	b=NySad/RIW+n7CHKes6dY3WGetTEnO8TfMXamf3qd9rGe9OhVvJM8yGlmJKUlfFrYaqaD
	 e/UDeHzHWDX48TcotyyAT08hwI2RFZdRMHi8cUZaXid7yU1oJit/6uxERFq4d1asAq1oZ
	 SlXJkxTa6qerHjYZWubCWHGHilMJBu9obn+SlcAMgNn2yGl3FSW53zdvprAChbbtSxS00
	 ljbOTgCLft+1DQFTjVq0QH22d7ROR9WvanICJUoJ67hqngtQ17UZY691OwHQczULyf5SI
	 IbgfNJ43Y+PpvkyflEWSTXfsxZglyjt6/Ea8uRsyv+FOBQD1kX+cFvdrvKa/GPnGSxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797470015;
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
	bh=79Kfj/ctBUN0WuGjoOYuIkaliUrbnFZIEIhm+0Amnuk=;
	b=TLDDQnQJJUgYe84t36KTM5HQSTOaJ5/3juEskqkE9cvSBnusBeVoF9eaFgsiyYbEJ+41
	 onLqQxdRSPvqSOnor4TKuFEsWCkWxcBCQ2/psvFPbmSifHoBsWPdz7BSQVrzHlor/PORJ
	 p6dnp/hwvznHhUrS1BIymoC9KgAMALq3bQ7ZXdSCyMBD0VIPMKeelR+PaYdXD8BGyHoH4
	 WEuvmyZVVzsbH3AeGaIE+quaHTHiyjVaKUMs6FOSXr2Px8xC4rV3PDQeclNaLMQTB54MW
	 vEpuhgJWUx0PQvgrpVdRMmrX5Kv794F4XFmZrV2U2ehRl1e04Wv0HTrKvQRU9RQczjw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797470015;
	bh=79Kfj/ctBUN0WuGjoOYuIkaliUrbnFZIEIhm+0Amnuk=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cd/TDILkhz4sDDVioQfqabRg+B0t5FKrPRNAaz+XJhSfpBvhHMNjYEG8J0d6wGEQU
	 kGfQdEednPbU8LsSg9s+RBsc+wzO4aEvIdzSm85v7sykkB2nQ++Yucwf4ly4MThvxP
	 DDVs0noKKIB/jaja5u7x286kPRCPQb5xS8g2QOr1yEcbgFdtiw/L70dX1GjYJDkszQ
	 xAg4ZUtldTP8O428AM9/XTd/GJ4/KL0Chjla9MGDWAQBQQb5CXAh113anWyS5E+69Y
	 8fddJz79LHWlPTwQabtH8E9NTUV+T+HIGhxYREkbOPbYJOIzJ47xlymkb494JNOK3P
	 vjAJtFWYuQkeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2247D820C1;
	Thu, 17 Dec 2026 01:13:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E9662FB
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 048BF40E59
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RhpkHbpNU2Aq for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 01:13:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1419B40E50
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Ru7O2g49
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1419B40E50
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797470012; x=1829006012;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=79Kfj/ctBUN0WuGjoOYuIkaliUrbnFZIEIhm+0Amnuk=;
 b=Ru7O2g49vCZ1axo5BunWeQ3Gz4138UhVE0pRcrU/uuKsfWI1DsNNbmL+
 rjRFeHs9l8fkpsj5r3MKUpDZ7CV5LshounBnff6gT/HZDs0+5NNhkSMAb
 TxTtHfRMEMAeBTqlREb2uR14SakVtUpAl4Fy7QQs2bDaWrhT0S9XyGL7M
 /beNqw4m+ChfAononPEbazaBQnadzFMoF3sYo9oGnJocF0f/8+CmYbsQf
 jxtBoFPn9LLoGMheIivYa43sHZ2M/Q/IB+tpSIvRL4wxvdA0ANJftVfmg
 ryAIqrPVrYmGK2mFpm3l2TzRiL6AEJJTY8Z0kkACCvUdkIcI4umfBvaXW w==;
X-CSE-ConnectionGUID: MbjBZH9mQ7ufIe18APjcfA==
X-CSE-MsgGUID: tLeh2w4oTaaL7n4nXS/xxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6497401"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6497401"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 17:13:29 -0800
X-CSE-ConnectionGUID: HbIC9duiRjqxJpreXqeqXg==
X-CSE-MsgGUID: WNGOgfMmQ0C6RXoraIUXrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17572106"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 17:13:29 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Wed, 16 Dec 2026 17:12:58 -0800
Subject: [PATCH iwl-next v6 2/6] ice: fix removal of PTP timestamp tracker
 during reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-jk-e825-e830-timecounter-v6-2-0ec1a718cb8a@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2494;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=lOnPlY1TFUzZyhbStuxdD0Baq6DYmJY5DzYZpAxrhpY=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmxlc4O1tnXvpM8XJcTUH5d6mJu8wHTz7Rrh80uaEp+17
 BF7lHiro5SFQYyLQVZMkUXBIWTldeMJYVpvnOVg5rAygQxh4OIUgIls/cjIcCUnzu+IkP583s+c
 Yg+KSmaorZ8cIlg38Wyu/Bo3jUmXXzH8sxfcY/m3sHr/HD2pd/HbRKRllPUWs55lDDRX31e5K5u
 bBQA=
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 7a25fe5cd5fb ("ice: stop destroying and reinitalizing Tx tracker
during reset") intended to modify the PTP reset flow of the driver so that
it stopped calling ice_ptp_reset_tx_tracker() during teardown and stopped
calling ice_ptp_init_tx_*() during rebuild.

Unfortunately, the commit only removed the calls to ice_ptp_init_tx_*().
This fixed a memory leak in PF reset. However, now a CORE, GLOBAL, or EMP
reset will leave the device unable to initiate Tx timestamp requests
indefinitely.

In practice the CORE and GLOBAL resets rarely happen in production
environments, while EMP resets happen after a firmware update that is often
followed by a platform reboot. This explains why this has not been caught
until now. However, it is trivial to verify by triggering the reset from
userspace via ethtool. For ice the following command will trigger a GLOBAL
reset:

  $ ethtool --reset eno8303np0 irq-shared dma-shared filter-shared \
                               offload-shared ram-shared           \
                               mac-shared phy-shared

Remove the call of ice_ptp_release_tx_tracker() from
ice_ptp_prepare_for_reset(), to keep the tracker memory in place so that
timestamping can resume after a reset.

Note that Sashiko AI may complain about the Tx tracker initialization and
teardown, but this is really a problem with the initialization order and
is being fixed separately.

Closes: https://sashiko.dev/#/patchset/20260821-jk-e825c-minimized-fixes-v1-0-9d0731eb4858%40intel.com?part=8
Closes: https://lore.kernel.org/netdev/20260916011213.1632286-1-kuba@kernel.org/
Fixes: 7a25fe5cd5fb ("ice: stop destroying and reinitalizing Tx tracker during reset")
Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 29f4e91c65f0..73c4a5818141 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -3121,8 +3121,6 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 	if (ice_pf_src_tmr_owned(pf) && hw->mac_type == ICE_MAC_GENERIC_3K_E825)
 		ice_ptp_prepare_rebuild_sec(pf, false, reset_type);
 
-	ice_ptp_release_tx_tracker(pf, &pf->ptp.port.tx);
-
 	/* Disable periodic outputs */
 	ice_ptp_disable_all_perout(pf);
 

-- 
2.56.1.663.g77904e546de3

