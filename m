Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EB0606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 29 Dec 2026 15:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dusWBe6C;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=DiUduze9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3665480D6A;
	Tue, 29 Dec 2026 15:07:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gOc2QZn-wr5d; Tue, 29 Dec 2026 15:06:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 10C1380AC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798556819;
	b=Ndjq+i5FzpGdImW8fwgoynhxJgxdgHyMdvVZDeA6gK+KZSJfm8qg7e21fVZlDsKCk6c8
	 1gsUdaH6BbNNolXggds2ZsVfC2hfAgXCc06rc1KrCpjO/FQNFB8SbfTOASAyNc+qtnj8w
	 flOweIAbYRsa0SkeDV7PSYUjh6+KBWxc2duWftpyLEXYaO+Qtzw2wuY3+0lqm0ItGXEs7
	 h5eiSEkeKObWC+HYP1sCqqi4qaDsASleHu4eBtYJHJ4VnvcMr03QITL7HhAIm+HbQSW/N
	 47kivLWIjUhbizUGEK0vnyAVrCPvHp2pdiEYTLjWMtNSz8BLcYRJpwSA0F/PUUErzqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798556819;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6BhNPkvlCnbcjoEQaWss1Gz7Fuh1ZNEk5fcMxH+OgkI=;
	b=dlUoJq1mhWCCFruaIsPEd3hH9W5IGlrufDfkPPAI+7QcebCcm9sA45vHovFSdP54L/3X
	 ty1k0z112ns+wPZNR8SX48WUa6WGMaYw0Uc2EjIvvMbvs9qDTrTgX0ZjgCKpEd7pDIzdn
	 wt+EjCi/OkYuPpnJOBRQYlrAOxUE0xpn4PAk5AV3/GURB7u1yuVV8EBUY/87TkvHBLbQs
	 rBK5Qq3nXhvs/HBPZnOmc8PbvTgqNrnItj7poySQMvLy1KfAdA+Ycgu6niEzNvxo2VkNi
	 R5mg0gdg8iaW7apgqW653fCCx4IU443N3q8OKG6/0HGLUFJJGW6HqOn2PvqtGoBK0vA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798556819;
	bh=6BhNPkvlCnbcjoEQaWss1Gz7Fuh1ZNEk5fcMxH+OgkI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dusWBe6CnAGaB1eui2SA2gYgsxQAQ1w1EtOOwBrzBp4DPndV8sjpoxwsHjmUEJltB
	 Yx/9aq6H7ZuvMxm5n+Pkgt06Ft4iQfBJNvEgM/hmE8Bzzthk+rLk/3ZfsvoHsyYAOY
	 LvlGq5Sp3ExUfcoSsenxFYtFhCZ+J1olb90IDTi88zg78FNt5rU2/+S65R3xW/5uEf
	 xBQppG1IQ3q6iU7s+edLHqiN21RGWS4ynlnfiLvsKi1luQ8ZwhKJ548pNWPRJSU+0U
	 42vrbq2d91YLchEo/RvUAqe/gYSC+PkdnhOYHT+BAksp3nkXL0870OXkOEcoU8vPif
	 6IHvJh1vibNUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 10C1380AC2;
	Tue, 29 Dec 2026 15:06:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F2A04A0F
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 04:47:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E466B403F9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 04:47:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lnMZF-98PTRm for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 04:47:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2B134403F0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=203.205.221.245
X-Greylist: delayed 71 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 29 Dec 2026 04:47:15 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256
 header.s=s201512 header.b=DiUduze9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=203.205.221.245;
 helo=out203-205-221-245.mail.qq.com; envelope-from=1045704958@qq.com;
 receiver=<UNKNOWN> 
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com
 [203.205.221.245])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2B134403F0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 04:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798519630; bh=6BhNPkvlCnbcjoEQaWss1Gz7Fuh1ZNEk5fcMxH+OgkI=;
 h=From:To:Cc:Subject:Date;
 b=DiUduze9gFvcoo55RlcCLCEkyq3yfIMN0Ov5gEjalJtZqOJYExJWq9fv1qepLwDiP
 m/rQ943nXJShmE3TMSPpjgB6pUdXF/QzbmkPkrmfQQujnJ3eg+GHLukj3ilgt6HEFA
 s1iLHSVYIU88YTFIX26OuBVeOsSPpdCGfnuyCh9o=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
 by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
 id B772ECC8; Tue, 29 Dec 2026 12:45:55 +0800
X-QQ-mid: xmsmtpt1798519555t95k12urm
Message-ID: <tencent_DB4E17ABA2494814FE1B4DA565EDF4C5BD05@qq.com>
X-QQ-XMAILINFO: Mpk1SqVBRfAQWKdqFF6yk/XEsJgoBQjsFGM+eHWgNxp5s1YGhms9mhBTj13xaF
 nqPmbiW1JohfJ5pJVazVZZWGiPEkELVKYa1Z/o92VLNsPEuTYvhGrA1LP9max5OW3MziJF5ydtiA
 f3C8vBbqW6nMuHjpjaZacJl0j4t9V+ZkuCMUZZtXOJRIHxVmVQ9dfW2Td1BNJfX/BXN8Z7eLfLce
 l+9TYxGdV+sde7RwQ7FwybmoForHinOeByNz7u827xoyTc03XO8dkSIkzquWLlAjThi0rIdVMymp
 AKWUiql2l3jadcCF334ACqgf6oFMZaWO8Gppj1wRuP9w6P9ZzPrB1hvO6SQiygZDxiSCJK0owilx
 C0HXDyZ5/Snvb4Znss/lTsH1vsk5Sdi+Ngbr/vQOH3XVlpX8NmLQeb1CuHTSVJlZflR0hC3mPtXb
 Z/bM9wzjkFAyGb1zwhpwaCXzA9MR0xFnipKx/fNuZppuqqbCT4KIHMj425YDHUC4OBWhKL1dprsn
 7QS4UHZEZd6ZDWMPlYgy1YvAH5d3RJTRTQRFwwU33jbCWXp2KSDhL1eSob5jdZ5ZI+yJxB2Tm5l1
 NuhtaKLfhh0qj6xLe0wH4EW4twUui01HgqQe/T08FdZ46jC1DOVjeQl0CR/DZFUkda1f0x6fyfud
 34S/4W0YVaCWPo0u/DeC7LS52mf9+mT/Jak3QOcCENDG7hSUQeUlrxw3Ae8zM9H1adEYhsNDYO1Z
 gxOGiD46ddbQBUrgmxbj6xwSKTw0n6wCeEmKRtWC3zDp/ugLvZ0CHFfB8BY+/EB/JEZgMUkaOfFl
 YOJTdsZ2S7ZDmaw6elix8d7KbjKv+NQxeGVh6b6wmN2v4zAxum0WVAs83zviF44JctvvG4VngQ1V
 PPC490UezRkNgSjqQT0UBUY9nUP/vuzRMbyFmYwPBmFEK3B4Rd0bV0+ThxdFcKYLZRsuofOLLTq5
 vstl3G2n3ISjPlmOH/ZNfxNrDHpNjWGZGRBNSBUpZtDbtSxik92OkeQCjZXLy7NFsdvCMEfnreHn
 GYp0BupEJVLJLsVukjPbMScjQSMZvAzYcySsbb3iC+sXh82/NskecwOKkdP/Vx8FTt27AdHw==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Jingyi Sun <1045704958@qq.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Jingyi Sun <1045704958@qq.com>
Subject: [PATCH iwl-net] igb: use div64_u64_rem() in 82580/i350/i354 PEROUT
 handling
Date: Tue, 29 Dec 2026 12:45:47 +0800
X-OQ-MSGID: <20261229044547.23932-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:06:58 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HELO_STATIC_HOST,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In igb_ptp_feature_enable_82580() and igb_perout(), the periodic output
half-period `ns` (s64) is derived from user-supplied rq->perout.period
with only a lower-bound check (`ns < 8LL`). Both functions then pass `ns`
and `ns << 1` as the 32-bit u32 divisor argument of div_u64_rem():

	div_u64_rem(now, ns, &rem);
	...
	div_u64_rem(now, ns << 1, &rem);

Because div_u64_rem() truncates the divisor to u32, any period >= 2^32 ns
(~4.295 s) silently truncates `ns << 1`, and any period >= 2^33 ns
(~8.59 s) silently truncates `ns` as well. In particular:
- A period of 2^32 ns (4 s + 294967296 ns) sets `ns = 2^31`, truncating
  `ns << 1` to (u32)0 and triggering a divide-by-zero exception inside
  spin_lock_irqsave(&igb->tmreg_lock, flags).
- A period of 2^33 ns (8 s + 589934592 ns) sets `ns = 2^32`, truncating
  `ns` to (u32)0 and triggering a divide-by-zero exception on the first
  div_u64_rem() call.
- Common multi-second periods (e.g. 5 s or 10 s, well within the 40-bit
  ~18.3-minute SYSTIM range) compute incorrect remainders and break
  rising/falling edge synchronization.

Switch `rem` to u64 and use div64_u64_rem() with `(u64)ns << 1` in both
functions, matching drivers/net/ethernet/intel/ice/ice_ptp.c.

Discovered by a deterministic static analysis scan for 64-bit divisors
passed to div_u64()/div_u64_rem(), validated by code inspection and
compile-tested on x86_64, arm64, and 32-bit ARM. Not dynamically tested
on live 82580/i350/i354 hardware.

Fixes: 1819fc753aca ("igb: support PEROUT on 82580/i354/i350")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 9 +++++----
 drivers/net/ethernet/intel/igb/igb_ptp.c  | 9 +++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index b2efa0a..667b8a6 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -37,6 +37,7 @@
 #include <linux/dca.h>
 #endif
 #include <linux/i2c.h>
+#include <linux/math64.h>
 #include "igb.h"
 
 enum queue_mode {
@@ -6954,8 +6955,8 @@ static void igb_perout(struct igb_adapter *adapter, int tsintr_tt)
 	    hw->mac.type == e1000_i354 ||
 	    hw->mac.type == e1000_i350) {
 		s64 ns = timespec64_to_ns(&adapter->perout[tsintr_tt].period);
-		u32 systiml, systimh, level_mask, level, rem;
-		u64 systim, now;
+		u32 systiml, systimh, level_mask, level;
+		u64 systim, now, rem;
 
 		/* read systim registers in sequence */
 		rd32(E1000_SYSTIMR);
@@ -6972,11 +6973,11 @@ static void igb_perout(struct igb_adapter *adapter, int tsintr_tt)
 			level = (rd32(E1000_CTRL_EXT) & level_mask) ? 1 : 0;
 		}
 
-		div_u64_rem(now, ns, &rem);
+		div64_u64_rem(now, ns, &rem);
 		systim = systim + (ns - rem);
 
 		/* synchronize pin level with rising/falling edges */
-		div_u64_rem(now, ns << 1, &rem);
+		div64_u64_rem(now, (u64)ns << 1, &rem);
 		if (rem < ns) {
 			/* first half of period */
 			if (level == 0) {
diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
index 638d824..ef499a3 100644
--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
@@ -3,6 +3,7 @@
 
 #include <linux/module.h>
 #include <linux/device.h>
+#include <linux/math64.h>
 #include <linux/pci.h>
 #include <linux/ptp_classify.h>
 
@@ -492,11 +493,11 @@ static int igb_ptp_feature_enable_82580(struct ptp_clock_info *ptp,
 	struct igb_adapter *igb =
 		container_of(ptp, struct igb_adapter, ptp_caps);
 	u32 tsauxc, tsim, tsauxc_mask, tsim_mask, trgttiml, trgttimh, systiml,
-		systimh, level_mask, level, rem;
+		systimh, level_mask, level;
 	struct e1000_hw *hw = &igb->hw;
 	struct timespec64 ts, start;
+	u64 systim, now, rem;
 	unsigned long flags;
-	u64 systim, now;
 	int pin = -1;
 	s64 ns;
 
@@ -594,11 +595,11 @@ static int igb_ptp_feature_enable_82580(struct ptp_clock_info *ptp,
 				level = (rd32(E1000_CTRL_EXT) & level_mask) ? 1 : 0;
 			}
 
-			div_u64_rem(now, ns, &rem);
+			div64_u64_rem(now, ns, &rem);
 			systim = systim + (ns - rem);
 
 			/* synchronize pin level with rising/falling edges */
-			div_u64_rem(now, ns << 1, &rem);
+			div64_u64_rem(now, (u64)ns << 1, &rem);
 			if (rem < ns) {
 				/* first half of period */
 				if (level == 0) {
-- 
2.43.0

