Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A97E606A31C
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 20:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=meTEERgZ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lXeD5QK9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20A4D605D9;
	Mon,  7 Dec 2026 20:07:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id adhtsBOy7jpA; Mon,  7 Dec 2026 20:07:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4820E605DF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796674025;
	b=J7aDnGpw+TgCI2316WuAoIvvJR/yo2t4IsWwxj6R2qMXZ76dAzFXBabeCiOmcQmxYe54
	 hUFOIdFcafS82PqiEOrqvk/1ic66zK33SUYAlBwv83tf+tR+wdfW1E66D8jYjYhJu7Kx3
	 4jBDEoyrP9l5fupl28wzh1PNLsBZzD6jDlpKEi9Ji7+7NAGLX3XRjTJnIsKn8XYQpicV1
	 +lPwL7tSAZ36YDEEjQ75ZUgTode/7nvD3numAYB6kbIKWNEUJJDa6x6YfpJ0NSwN3OoAk
	 Grkfcm8adcL7m4CV6/4na0qgCAxennndPqyAUnkIPKCQe3skM4cG+b+ECgSynAi+Xnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796674025;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ODcTm+UdmZanHIGlFG5BFxA757E2r4eD59u1UEc9QUk=;
	b=S80Z8DIzB592kSMQA2gSWLOkNVYyn0lO2vsZf3984dcGMKF3ls3JWzNGqHy1VLqYPQq8
	 WVXwrV923a4n/kkJwrnWxjTN92zZTZZfhL2jpvB4bfB59qGlrj+7ieoHG26QpKR9UFbkM
	 j0HNb8FCuHoaWZQQxoCZxtr1Yfm5XtT6ZpiuwpBroWorkRmHDVxJzPXQMwSYv8cTjJUB9
	 V1cE0HKbtwZq+YzKn+DxusbUmkrKclJikzzQCTMNF/xUDCr+dYLGFtWB+GCiyugNkWb+C
	 ZBwdJdFCZJSL8iP3t2C4u7P8fGfXOG+aue4T1m3FgBtdM2+hYjndUms80aLFqsa4SnQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796674025;
	bh=ODcTm+UdmZanHIGlFG5BFxA757E2r4eD59u1UEc9QUk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=meTEERgZcOh9+YQHKCO3lbFDieXi1Bz87heuTEBi8rU5aNUJEt5esmR0uRGb3ZVmq
	 Db18hmONxIcc260L4ikCmxC9lir1awziOoeY/x79BVQeF5eMTJ6R65m6Vk5TvEroRo
	 giIlBxparceNcJwsNj3imCAI2bat89NMoAVwqApgWIY2OZVtZcfre4bQUZHZF7m+lO
	 /uSVXBuE7bKDZLVKYyDBGwMPmo0BaMd8QJdxW6olbVXQGrn948aNpK+ouNvKtN90t+
	 o69CXlJHp+OgzIWPDiD69pK7pbNZpN2px+Ay/A/RPopmF4usga/cEUkmPnaohWsQNE
	 Zoo8i5FSR5tcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4820E605DF;
	Mon,  7 Dec 2026 20:07:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 96117372
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 20:07:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 937FD80B09
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 20:07:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fCD3i-FRhJWq for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 20:07:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9DCD880A82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.9;
 helo=mgamail.intel.com; envelope-from=maciej.machnikowski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=lXeD5QK9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9DCD880A82
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 20:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796674022; x=1828210022;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ODcTm+UdmZanHIGlFG5BFxA757E2r4eD59u1UEc9QUk=;
 b=lXeD5QK9Ix8tMEd4orTyYT04ooaQnvP46eYP2pWhIioXtFN3xaFefN6J
 7+H14qffOhQ8JieSXN5YkbmIFPDu4AnlQfz02Ao1uHD4jbSw3F4iwknSz
 MfW+CiM30gGe2YWcO31e+q+aMH+I4kpaFyGyUxq7K9XvuGVeCfdozmCXv
 dZntBbDBUvBmyPU+k7FAZahpoQ3Xb2dJEyC8aVq4U+1r4ViefFiENpsSb
 USwZes4yXN8HBgnU0bms+B9/+p6IJmGdahJE4z5c4O1KaHX+7+enTwnQN
 x9iIFpdLf2ZqlQBgkwktt1yAG1gRVS+muTMJtOC/bSwXCN/aXxJ8BptX9 A==;
X-CSE-ConnectionGUID: DR6Nuc9vQb++Oz5WM706Zg==
X-CSE-MsgGUID: UQJUUGdjTT60FGFnwFO3JQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5516837"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5516837"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 12:07:01 -0800
X-CSE-ConnectionGUID: 6sRJfIYFTWSt0GO+sbulSQ==
X-CSE-MsgGUID: Kgo8/TkOTC2fZNM1QVZYmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15256534"
Received: from unknown (HELO localhost.igk.intel.com) ([172.28.191.211])
 by orviesa009.jf.intel.com with ESMTP; 07 Dec 2026 12:07:00 -0800
From: Maciek Machnikowski <maciej.machnikowski@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: maciek@machnikowski.net, netdev@vger.kernel.org, vadim.fedorenko@linux.dev,
 Maciek Machnikowski <maciej.machnikowski@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH iwl-net v2] ice: fix slow signal rise on SDPs
Date: Mon,  7 Dec 2026 15:06:37 -0500
Message-ID: <20261207200637.151741-1-maciej.machnikowski@intel.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an SDP (Software Definable Pin) is configured as a periodic output,
the driver already sets PIN_DIR (output) and PIN_FUNC (routing the pin
to the timer's AUX output) in GPIO_CTL, but leaves TRI_CTL cleared. Per
the hardware definition, TRI_CTL (bit 5) is meaningful only for single
ended GPIOs configured as output and driven high: 0b tristates the pin,
1b drives it high.

With TRI_CTL cleared, the pin is driven low but tristated instead of
driven high, so the high level comes only from the pull-up and the
rising edge is slow. A device that timestamps this signal sees the
rising edge late. The measured delay was ~6 us, and it depends on the
board and the load on the line. This adds an offset and jitter between
the PHC and the device that consumes the signal. Examples are a second
NIC using EXTTS, a DPLL input or a measurement instrument.

The problem was found during development, while validating periodic
output signal quality with an oscilloscope. It was not found by static
analysis.

To reproduce, enable a 1 PPS periodic output on one of the SDPs, e.g.:

  testptp -d /dev/ptpX -L <pin>,2
  testptp -d /dev/ptpX -p 1000000000

and probe the pin with an oscilloscope. The rising edge is delayed by
~6 us.

Set TRI_CTL, the only missing bit, whenever the pin is configured as an
output, so it is actively driven high. TRI_CTL has no effect while the
pin is driven low, so it is safe to set it also when the periodic output
is disabled. With this change the rising edge delay drops from ~6 us to
~50 ns. This has no effect on pins that are not single ended SDPs, such
as the differential 1PPS output.

This change was tested on E835-CCQDA1 and E830-XXVDA2. It is firmware
agnostic.

Fixes: 172db5f91d5f ("ice: add support for auxiliary input/output pins")
Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Signed-off-by: Maciek Machnikowski <maciej.machnikowski@intel.com>
---
v2:
- always set TRI_CTL, also when disabling the output (Vadim)
- add tested hardware to the commit message
v1: https://lore.kernel.org/intel-wired-lan/20261201080620.149128-1-maciej.machnikowski@intel.com/

 drivers/net/ethernet/intel/ice/ice_hw_autogen.h | 1 +
 drivers/net/ethernet/intel/ice/ice_ptp.c        | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_hw_autogen.h b/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
index 082ad33c53dc..1d538a04196c 100644
--- a/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
+++ b/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
@@ -154,6 +154,7 @@
 #define GLGEN_CLKSTAT_SRC			0x000B826C
 #define GLGEN_GPIO_CTL(_i)			(0x000880C8 + ((_i) * 4))
 #define GLGEN_GPIO_CTL_PIN_DIR_M		BIT(4)
+#define GLGEN_GPIO_CTL_TRI_CTL_M		BIT(5)
 #define GLGEN_GPIO_CTL_PIN_FUNC_S		8
 #define GLGEN_GPIO_CTL_PIN_FUNC_M		ICE_M(0xF, 8)
 #define GLGEN_RSTAT				0x000B8188
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 30bc2d8aed9e..10ff28e0bf5a 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -1761,7 +1761,8 @@ static int ice_ptp_write_perout(struct ice_hw *hw, unsigned int chan,
 	wr32(hw, GLTSYN_AUX_OUT(chan, tmr_idx), val);
 
 	/* 4. write GPIO CTL reg */
-	val = GLGEN_GPIO_CTL_PIN_DIR_M;
+	/* TRI_CTL=1 drives SDPs high instead of tristating them */
+	val = GLGEN_GPIO_CTL_PIN_DIR_M | GLGEN_GPIO_CTL_TRI_CTL_M;
 	if (!!period)
 		val |= FIELD_PREP(GLGEN_GPIO_CTL_PIN_FUNC_M,
 				  8 + chan + (tmr_idx * 4));
-- 
2.56.0

