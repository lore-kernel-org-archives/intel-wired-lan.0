Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A386606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bo18l++e;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QCTF2ODw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DEA3F60B56;
	Thu, 17 Dec 2026 21:20:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3y3kgxI_Ji1U; Thu, 17 Dec 2026 21:20:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4868C60833
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797542456;
	b=R0vowq9kWTijf1zg6p94Vi973sUf1hDnx3+fPsd/w+yF4P51m84VCAsmdOC3D2U3NCjV
	 gx2j9ADkw7eF690/TcJcLwosoFhaKf+vnF4sZJgWrbZEWZJMS+yLspdCvpXQfDDzNt56d
	 I4ZuidfR6X4EBylhn329qAUKYqZhaUE8I6BBwbPtxQqJOT0kJmXa4abQfDwAmZRq1Vjuw
	 3HMAM3zWSTSaH4XQzvH1UMj6VuJOTRjUtz/2bwesOU3J8YSp+O/6MlnOnR0ER1ttypIkT
	 fPB/8HnTslBfNjPTkqznAdnG0rtNfGBtBYE/lKtJQ9T7UIJ0lz8h238yby+TkYIgzEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542456;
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
	bh=IF+DmOKFuRXdm72Z4oSZAPRyTyfAtjt/lipzCTjcDuA=;
	b=ndMX6+gA8X0nCCVgYx9ABcgiYyr1ThU1THf+kIc6WijCN4cjCGwNgywmJBQvz5r+8YG3
	 A9Y/r2Qse2hMM6o0RJSh1GAM4uKm1nlWI1HlHLsHBxgAU1OsRSKMI8z9QgYSjc0ijyYVH
	 EwYwvsdQMgaJjmgLzo+1rDT2LM1Fa5xpnzf8ZtqJtn8I9RoDe31OyVa/i9F1TbAZRGe4L
	 H1L21eYAqWdDaJuhJ/qMHKQSixPTMnMxc1ZjGBeJVvhw2/tPNWn0ktg1Qm0kQvNCNzaXD
	 LmrkTmE5gunKdf6gEfLge0qaH0XoxVXu5Cz20DHJ+w4CjlOUAMVdCipFlMjz9RX9NCw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QCTF2ODw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797542456;
	bh=IF+DmOKFuRXdm72Z4oSZAPRyTyfAtjt/lipzCTjcDuA=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bo18l++eE6RsvW92Ca+DRujFX4Q5tndiTjZl1torSDO+d+Llhsynn1P6u/TbR4Ho1
	 XIflpxbyTmaFuAOHBwrpG9Q4Na4PZtT3TGOP70AC7ntHDGVpRGXc6uLKa+OD11Fd8e
	 kouatQQgVgexoJUSXgSXPrPZwWV5N9HQ+dGPyzbhPQ/wCAyea80xQlD3wq/erVsFdt
	 aPu0GTkJCFmiR/7OMFtyH3g6R0hvsoyAN1tjWYn1AKGdrs3Vgv3wZ+AT/HT9l83Rme
	 4fVnaQaORmYq/2W7/4n3rIOpFosWUH55hCwG54L/Q6ggZf7md7twavp6GClceAxPoT
	 LNZI2RUKTyTDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4868C60833;
	Thu, 17 Dec 2026 21:20:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 11F58C6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 046B660E9C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qzYHerwn3SWH for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:20:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3B1A960BB9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=QCTF2ODw
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3B1A960BB9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797542454; x=1829078454;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=IF+DmOKFuRXdm72Z4oSZAPRyTyfAtjt/lipzCTjcDuA=;
 b=QCTF2ODwV5eKW9w/VEQ0zLl1IZurCbXzEIOEMgH5YKUxCtgWXOzcfQCT
 MhE/aBH5B9wRTJ1cj7+J9kWHw9s30jeKuVB/I3KcshNBN+Q45Uu9m3UvC
 IPnP33rVpe6E4FAC8ajtDjGYRXvHPOmsyVcizFTMkbbixMLVrQwKqycLt
 vNPOUolXXyW6drUa6Owum0Wa/f7JtBD+dquhcnyZji16pZ/1Z1tvJEIJz
 2tYXs8t9jSEoDdZLq274FIDiO5cSLcVWNBJ1wMV1YGranCPWGWh6imJwI
 8gi5+bvZAJnsHQeT7ZyW4RT5ZaYNZuibzUB3dPHANArX3VovMPPfy9haQ Q==;
X-CSE-ConnectionGUID: TBFmHvLNSsiDlHOaianFZg==
X-CSE-MsgGUID: wqx5CDxVTmGIB9Y/2+SPvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6690347"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6690347"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:51 -0800
X-CSE-ConnectionGUID: /7WHSl72R0mFFlD7ml63XQ==
X-CSE-MsgGUID: 4+esTzYtS2WkyEtSxhbA7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17953543"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:50 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Thu, 17 Dec 2026 13:20:35 -0800
Subject: [PATCH iwl-next v7 3/8] ice: mark all port Tx trackers stale not
 just owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-jk-e825-e830-timecounter-v7-3-b2071436060a@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2461;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=u9UDLiRNzYrFyd6kVmqsmrUwEUl8ABvY19+kcthNiPM=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyVIK3Uxp17XKfvuf2q2ITZMEOV+VRD+TaLaucn0zw3N
 b26ccuyo5SFQYyLQVZMkUXBIWTldeMJYVpvnOVg5rAygQxh4OIUgIlonWL4X7oyNX/bhz8dNwL8
 HqX1PN93cPLLT8ujDHKPdGYWapqyT2FkmOb777guh1um/zzvzy0O1XKby5z+yGxQ3dDkaxbRoPW
 eGQA=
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ice_ptp_reset_cached_phctime() function is called when the driver
performs a direct clock adjustment either via ice_ptp_settime64() or
ice_ptp_adjtime(). To ensure that timestamps do not get extended with an
incorrect cached offset, all outstanding timestamps are marked stale to
prevent reporting them to the stack.

This was only done for the timestamp tracker associated with the clock
owner, and not for the other ports. Introduce and use the
ice_ptp_mark_all_tx_tracker_stale() function to mark all timestamps as
stale, not just those operating on the clock owning PF.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index ac48703ae97e..25ed95c212d0 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -848,6 +848,31 @@ ice_ptp_flush_all_tx_tracker(struct ice_pf *pf)
 	srcu_read_unlock(&ports->srcu, srcu_idx);
 }
 
+/**
+ * ice_ptp_mark_all_tx_tracker_stale - Mark all unfinished timestamps stale
+ * @pf: Board private structure
+ *
+ * Mark currently outstanding Tx timestamps for all ports as stale. Called by
+ * the clock owner when a time adjustment is made to prevent accidentally
+ * extending timestamps captured before the adjustment.
+ */
+static void ice_ptp_mark_all_tx_tracker_stale(struct ice_pf *pf)
+{
+	struct ice_port_list *ports = &pf->adapter->ports;
+	struct ice_ptp_port *port;
+	int srcu_idx;
+
+	srcu_idx = srcu_read_lock(&ports->srcu);
+	list_for_each_entry_srcu(port, &ports->list, list_node,
+				 srcu_read_lock_held(&ports->srcu)) {
+		if (!kref_get_unless_zero(&port->ref))
+			continue;
+		ice_ptp_mark_tx_tracker_stale(&port->tx);
+		kref_put(&port->ref, ice_ptp_release_port_srcu);
+	}
+	srcu_read_unlock(&ports->srcu, srcu_idx);
+}
+
 /**
  * ice_ptp_release_tx_tracker - Release allocated memory for Tx tracker
  * @pf: Board private structure
@@ -1036,7 +1061,7 @@ static void ice_ptp_reset_cached_phctime(struct ice_pf *pf)
 	 * to us extending them with the wrong cached value resulting in
 	 * incorrect timestamp values.
 	 */
-	ice_ptp_mark_tx_tracker_stale(&pf->ptp.port.tx);
+	ice_ptp_mark_all_tx_tracker_stale(pf);
 }
 
 /**

-- 
2.56.1.663.g77904e546de3

