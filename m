Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14182606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 21:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mmr7khxL;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XkvHMoxf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8421506E1;
	Wed,  2 Dec 2026 21:11:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ceHsL5VSnp1f; Wed,  2 Dec 2026 21:11:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 155FB506E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796245872;
	b=reEgLNCWthP5k14yMxXgvPjsMFTB6tz2PM5Qt2WzR4ZKBxxRHl5+ARhMJaBunBdePbeJ
	 nJKD8+Z9DJfBQzJu60xX0K1fhCBSKkkZAMx5AjtvQPCUg1FEPaG5tE/lKblS0Drl3IkZ/
	 mN6z5UN2t6pB8fyqoXrPrjpiyYEVFSIIEcHEPsAVnpDQ5YczVzkbQmTCG+zZolYT4mpaE
	 fz9YEIAFzEztSXL8aLQEDF2OwT/5A36Q5Zyc+O5Cr92VyCCagwsj95KWi9DMbldwP/Ku5
	 GMjH5HCs2ClZHxDHHdlo928fGtF36+Qcf85VA/cICYSEI64Oe9vov1AmMsTsnDd/EZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796245872;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Y4H71I31hu8nthAZRhJXJ4GiQqxTFen/OBpvXPPCnXI=;
	b=s8bElRl7xCV+IbicOsN856lsIHIeAlwygQPWJM+dX9gbReg1niwq7dTwkv7t/gCCiUKG
	 peT0xThdNmWSAPOKFfpp8jt8XRa1TTHr82kHWcL1SHEamqtw33JuYfIwPmJDbm87BeDkE
	 kaAZCsUeKDse25qQ9TpJzSC5VbW3qpgQZmk6GFiuIq/+Szumkb7tDUUS3Hbbyf0EwJj/+
	 SkLtAS4m4B3Y15Ddhf+q5nnr8h/ACL/q4lHkJKGg19IVPKV4sOrt/fFxv3joQfBYG3xuJ
	 YEOPcyPkudSaFbnWCwub6UWyUV03d56x9VHipThhO/K6244JByC+VqPy9jZe7g6nXSg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796245872;
	bh=Y4H71I31hu8nthAZRhJXJ4GiQqxTFen/OBpvXPPCnXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mmr7khxL7bs0C/dNeUCHh/fDdUUHD7D89ioL+eekRnx5OgO1Oyrb9gOnVhmewG0sY
	 jjJsgzw+zbdoAwOfF/W2gYcQBVh7WASPG7VN35CJ3SM99lTr9h/Je19biKiXsl101q
	 JAtBGIrSF2DahQjtrAth1LDzVOMPT3gO+r5QE99Mx1v7WB4DeeMkfylkToagvFUf9X
	 ikIgEXaAlZ59PnlJUYIiVVyhJyW3/JY8rt19+tqWOQMT1iwNvEaFe/ZPctixko0r5v
	 czVOkqjfnd+wgtwlHnfxdRTtYv8NYDDmlfDn1x6lY5f7MuiDe7fKw8IvnjxkKhUtXZ
	 YaBH4Dnx/3E1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 155FB506E8;
	Wed,  2 Dec 2026 21:11:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 97F8739B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:11:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 89F4C400FD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:11:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 33unm271O5gZ for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 21:11:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7DBFC4007A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=XkvHMoxf
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7DBFC4007A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796245869;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Y4H71I31hu8nthAZRhJXJ4GiQqxTFen/OBpvXPPCnXI=;
 b=XkvHMoxf7fPM17+KuncYU2Kz5UQt2o8DrT3gRGjXF7cpXqgMoZZSnIouK0ir712GqJDIf2
 n7KIUlXA+aj0LSZY0fF+ezMx2c6ET8fMROHDuf+j1NU5RCZtJxd+OnuheO6XIEIAEg6Kpo
 5vr7YDpvA0wxOWltMkoIrPaMC9Nw/DA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-306-rwGY4XZmPnyH2rxGJrQbIw-1; Wed,
 2 Dec 2026 21:11:03 +0000
X-MC-Unique: rwGY4XZmPnyH2rxGJrQbIw-1
X-Mimecast-MFC-AGG-ID: rwGY4XZmPnyH2rxGJrQbIw_1796245861
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DB367191AF2B; Wed,  2 Dec 2026 21:11:00 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A18CA7ED; Wed,  2 Dec 2026 21:10:57 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Alexander Nowlin <alexander.nowlin@intel.com>,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] ice: skip the SW pin description on boards with
 generic DPLL pins
Date: Wed,  2 Dec 2026 22:10:45 +0100
Message-ID: <20261202211046.3007751-3-poros@redhat.com>
In-Reply-To: <20261202211046.3007751-1-poros@redhat.com>
References: <20261202211046.3007751-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: Brk1boFKhY22vTQZjonC1ArltVxecP5-_DYpjsms76k_1796245861
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_dpll_init_info_sw_pins() describes the SMA and U.FL wrappers by
pointing them at fixed positions of the input and output arrays, inputs
4 and 5 and outputs 0 and 1 on an E810-C SFP, and reads the ref-sync
partner of the input it picked. The arrays are sized by the pin counts
firmware reports. On a board that does not match the Intel reference
layout the driver has already fallen back to generic pins, and when
such a board reports fewer pins than the reference the reads run past
the end of the arrays.

The wrappers are never registered on a generic board, but
ice_dpll_init_pins() still calls ice_dpll_pin_ref_sync_register() on
them, so a stray nonzero partner from the out of bounds read would pair
NULL pins.

Describe the wrappers only when the static pin table is in use and keep
their ref-sync registration under the same condition. The default
programming of the PCA9575 clock mux stays on the generic path, a board
that has the mux still needs its SMA connectors switched to inputs.

Fixes: 2dd5d03c77e2 ("ice: redesign dpll sma/u.fl pins control")
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Reviewed-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
Signed-off-by: Petr Oros <poros@redhat.com>
---
v2:
- repost directly to netdev, no functional change
- note in the kernel-doc of ice_dpll_init_info_sw_pins() that the SW pin
  caching only happens for the static pin table

v1: https://lore.kernel.org/all/20260917190258.3239282-3-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice_dpll.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c b/drivers/net/ethernet/intel/ice/ice_dpll.c
index 4410dbd2b231b6..791fc95bab5e6d 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.c
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
@@ -4486,15 +4486,15 @@ static int ice_dpll_init_pins(struct ice_pf *pf, bool cgu)
 			if (ret)
 				goto deinit_sma;
 			count += ICE_DPLL_PIN_SW_NUM;
+			ret = ice_dpll_pin_ref_sync_register(pf->dplls.sma,
+							     ICE_DPLL_PIN_SW_NUM);
+			if (ret)
+				goto deinit_ufl;
 		}
 		ret = ice_dpll_pin_ref_sync_register(pf->dplls.inputs,
 						     pf->dplls.num_inputs);
 		if (ret)
 			goto deinit_ufl;
-		ret = ice_dpll_pin_ref_sync_register(pf->dplls.sma,
-						     ICE_DPLL_PIN_SW_NUM);
-		if (ret)
-			goto deinit_ufl;
 	} else {
 		count += pf->dplls.num_outputs + 2 * ICE_DPLL_PIN_SW_NUM;
 	}
@@ -4849,7 +4849,9 @@ static int ice_dpll_init_info_rclk_pin(struct ice_pf *pf)
  * @pf: board private structure
  *
  * Init information for software controlled pins, cache them in
- * pf->dplls.sma and pf->dplls.ufl.
+ * pf->dplls.sma and pf->dplls.ufl. The wrappers are only described when
+ * the board matches the static pin table, a board with generic DPLL pins
+ * keeps the arrays undescribed and only runs the SMA control setup.
  *
  * Return:
  * * 0 - success
@@ -4864,6 +4866,8 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 	int i, ret;
 	u8 data;
 
+	if (d->generic)
+		goto init_sma_ctrl;
 	if (pf->hw.device_id == ICE_DEV_ID_E810C_QSFP)
 		input_idx_offset = ICE_E810_RCLK_PINS_NUM;
 	phase_adj_max = max(d->input_phase_adj_max, d->output_phase_adj_max);
@@ -4929,6 +4933,7 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 		ice_dpll_phase_range_set(&pin->prop.phase_range, phase_adj_max);
 	}
 
+init_sma_ctrl:
 	if (!ice_is_feature_supported(pf, ICE_F_SMA_CTRL))
 		return 0;
 
@@ -4947,7 +4952,7 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 	if (ret)
 		return ret;
 
-	ret = ice_dpll_pin_state_update(pf, pin, ICE_DPLL_PIN_TYPE_SOFTWARE,
+	ret = ice_dpll_pin_state_update(pf, d->sma, ICE_DPLL_PIN_TYPE_SOFTWARE,
 					NULL);
 	if (ret)
 		return ret;
-- 
2.56.1

