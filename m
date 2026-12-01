Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C60606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 08:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OXamASeF;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gPfuVWt/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7326660ABC;
	Tue,  1 Dec 2026 08:06:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mrVf1IkjUTN4; Tue,  1 Dec 2026 08:06:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A6062608B6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796112402;
	b=ptQ0GiQ7PO38r6xcTzcLiF1VGFwm4ZyudAKI9pziUVT97nGb3nP+zPGqvBGl3jbMCJRL
	 2eST8gmpfMCMzTZB1o/VfCLK2/9o8BFFpa7k8TS6Q0H3V5wtNcrJFODYm2Pqbhu30BJXB
	 xTkO9p+m7bzL6+lcK3Sb9R0qmTbfAU4dAl2Ve2RVB2HY0WMFLtDnSuw8B07sMq+jOfuKx
	 5WfU0iJY+FmF3SuqzttkFQUUp8BgwRfWiYSwX3WYDUXHzn4KHJkX3oA9hnJeMbJyEmXJS
	 tR2i5jpnHl3y581+Hyeqq1GgNKKJZSCFeZrFttdHLOdvOnR7qG8j38JHtk56jErtO3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796112402;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=429LOyfkjbHQdAQFqDWTCmmRYRd0Fyf9s5STchs8xQY=;
	b=KItXGnovVm7D7aGUcObRBTQaaawPCWGhDCowcDrKOC09J20aTsAX/5hWstBkLVkW9UFe
	 kUtHzGwnhGfPCBVkSUo69qwQMw7LrZ8kkKd25fVwb1CA3TewLCxPHOOW8/dwmh/x/ndrq
	 +1+xaRblIoyuMHCJlrHe78qt3knngOX94CZtiXCJHH70ZqgFe4hnrBF4C2z+WdgxfdOdS
	 ENUDYP5UABEBAzKPIDP8E8+F/4igxYgVQfjyvmvAsh2ldhtF71vhjSQs1iTvv+hg8sTG9
	 BXOhHTWmtrgRkLkl/1YHuE6wlCnjgIhYDXBuSwrXBrMv72UN8Nkn2sFReIM3DBRZg2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796112402;
	bh=429LOyfkjbHQdAQFqDWTCmmRYRd0Fyf9s5STchs8xQY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OXamASeFHMcSRM1yC3MxuwtvRtARQDrosK1aiHAsZ+QjKla0ZKqYXndUz7voZKi10
	 X2Waxul5rijJRXKugysjP6M+hCXaXMLtS5dhrmMRk3K3ge1eTNvuWOM62246atB5EK
	 RPtQcgMPLNivQF78+ldDtwJCPBlo4wlpYakXy5/pT6+lPPHOFRPVkCIolYqaETwP+n
	 YKDfh6ab23L4MxFon2qKrR111fpd77tALaim1E5xIGnaYuxg6Z506sRIk2C1nmDSyw
	 YI0/wPcoAUGLTQhTRGgLcKa5z3UTF24PCAYHvBcqqCPfy1TklGPongDt0RztR10zEP
	 l06fCADRwdFwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A6062608B6;
	Tue,  1 Dec 2026 08:06:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B33BE158
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:06:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 90055407C5
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:06:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZsUvipeSnxRK for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 08:06:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 20890407C3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=maciej.machnikowski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=gPfuVWt/
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 20890407C3
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796112400; x=1827648400;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=429LOyfkjbHQdAQFqDWTCmmRYRd0Fyf9s5STchs8xQY=;
 b=gPfuVWt/juSdZGKyIjc1pCcbGdaiZe481RGnuZHNKFNtSRvjdCR702+R
 QQcnZ9ygoW256oxhSMqMpNSOSQFdVtU0ugyxynubPUKtRO11ri8/h5Yg0
 O4duC2+jAhmTDgge8TTtw1Cby5pVwKMLCDrPcSBAvCnxL483IV6a7VILm
 +RLAOxYr9R3seCbeZWki91/Lrg2WrZx7mdNC4ibx/z3htAmSGVKVyNkz5
 jyuwTTthLokpycnOI06WwuBo1SaGBvI1Z1pd7waYtKG0cyEYhYWJKoTof
 Ru+5Ah5G/+b086TMRc1ycRf3B0jFVIX2rFE8XT0Sh4kQ1N2UHz70kpm+N Q==;
X-CSE-ConnectionGUID: gfDZBeBQRj+Qhq09/Vo2HQ==
X-CSE-MsgGUID: 4Gwl8V4VSKmMsq3/rGid6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4939268"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4939268"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:06:38 -0800
X-CSE-ConnectionGUID: aGMHhDFSQsWP4pMgioKo9g==
X-CSE-MsgGUID: oq47FgSjTd+wD78vRZNGzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="12985439"
Received: from unknown (HELO localhost.igk.intel.com) ([172.28.191.211])
 by orviesa005.jf.intel.com with ESMTP; 01 Dec 2026 00:06:38 -0800
From: Maciek Machnikowski <maciej.machnikowski@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: maciek@machnikowski.net, netdev@vger.kernel.org,
 Maciek Machnikowski <maciej.machnikowski@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH iwl-net] ice: fix slow signal rise on SDPs
Date: Tue,  1 Dec 2026 03:06:20 -0500
Message-ID: <20261201080620.149128-1-maciej.machnikowski@intel.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Set TRI_CTL, the only missing bit, when enabling periodic outputs, so
the pin is actively driven high. With this change the rising edge delay
drops from ~6 us to ~50 ns. This has no effect on pins that are not
single ended SDPs, such as the differential 1PPS output.

Fixes: 172db5f91d5f ("ice: add support for auxiliary input/output pins")
Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Signed-off-by: Maciek Machnikowski <maciej.machnikowski@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_hw_autogen.h | 1 +
 drivers/net/ethernet/intel/ice/ice_ptp.c        | 7 +++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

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
index 30bc2d8aed9e..803744ff1a89 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -1762,9 +1762,12 @@ static int ice_ptp_write_perout(struct ice_hw *hw, unsigned int chan,
 
 	/* 4. write GPIO CTL reg */
 	val = GLGEN_GPIO_CTL_PIN_DIR_M;
-	if (!!period)
-		val |= FIELD_PREP(GLGEN_GPIO_CTL_PIN_FUNC_M,
+	if (!!period) {
+		/* TRI_CTL=1 drives SDPs high instead of tristating them */
+		val |= GLGEN_GPIO_CTL_TRI_CTL_M |
+		       FIELD_PREP(GLGEN_GPIO_CTL_PIN_FUNC_M,
 				  8 + chan + (tmr_idx * 4));
+	}
 
 	wr32(hw, GLGEN_GPIO_CTL(gpio_pin), val);
 	ice_flush(hw);
-- 
2.56.1

