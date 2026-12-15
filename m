Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45815606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 15:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4Y/a8uya;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=sn0Rjnbl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2241380F62;
	Tue, 15 Dec 2026 15:40:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6-CoSRjceVec; Tue, 15 Dec 2026 15:40:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F1A3810A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797349238;
	b=i5yYy67FCbwLRx5qtbpgmFFuOgkT0TibJ1sf9s6i2z2WxdKiLurqSB6Rh/wtYLSo6v3Y
	 AocOhMbmxuiqv3k3iAF/24nntm15AwPubi2tS7ajWZAg+9NCPMxUdLTnLY44ga90Om+UM
	 ye3Ssmc7CjnChJFd+cHccUdpx+fIMr11uY41NXPOCBiwc6qXEF3brwmqylD4D1FCJ4C0a
	 VDhu6wV9GaAM1jJVJpmO8zaoqHWzHJUePM/sOYSH8QDLqT0dPg5PDDPv9WPrgsGRBheHZ
	 OTV2pXJvFt8Dbhvc8xuv/JfH7GNpO38xe7GnkmBQLR5t8R+v+WcDS6QAjam6yMiJteg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797349238;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 Received:Received:X-Farcaster-Flow-ID:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=//PVvqMF1lId22VibP1mn/ucqmtwNF85cGhjfFOAXVw=;
	b=TJQCVtwHctnDLXVJwYLKB4A9obJBU/lIa7NOlAmkwJgkiwQI9km7e4KXTZr1PB4ScYW1
	 mM4i9W8+ul+nsKGFQkQxlw/Zb3pMNFrSTRudzqYp00ufvvSwH+Tc4jOi448XmdacClqpK
	 ihks3EIn/ksefcXoDqdRWx+EfGGvRST0bpHey9eUIbUZZUh4cH1HpTAi1WoIfp6QO/AtA
	 tkNQH55kvxxf5xNEB0Jqkgv4D5BsBAsEH1J+uVCls5rBzo4sWYoisdi/K7bjRNuo3pVY4
	 mOkaekJWBQ905xvPziIANUxUGH58BQc8YyCrpMtfO9ZnaA/l20z/mDhAvtR2qU5kaCg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797349238;
	bh=//PVvqMF1lId22VibP1mn/ucqmtwNF85cGhjfFOAXVw=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=4Y/a8uya8l+59lnv4wUV8SwVpnuuaPPQRVREnrSqQo4/6YcL+dWvT9NczltgZxF2+
	 Y7sVZGVSJmD3aZlI2yIM9Mlr9SV3yjbqmbq/svX1nmnzR64u8iG5R+Bj8dS6AQYv//
	 plTSdnxGsIwZi/vYGh6AkJtUN6kXx5/66hmkfku852vgK9Cy0sP3JOqk+lVRodzGaf
	 BAUtEnCTqsM/7EbAyLEU5hH48dUluT7CH0N0fav5FLqn1Old2Y6CTuqrXLEAU1d9HW
	 XpK99n5zeAkNkvURHxvmfsbd14JC31EVe7prrdLhBHcQaDww7OJ42PJeYfzNeQdDhB
	 1ASE00Dz+Xqag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F1A3810A4;
	Tue, 15 Dec 2026 15:40:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 848FFF3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:40:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6A6CD40CE6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:40:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4FIeyDwzyQCb for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 15:40:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2A61D40CDE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=35.155.198.111
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.155.198.111;
 helo=pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com;
 envelope-from=prvs=80230401c=hagan@amazon.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=amazon.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256
 header.s=amazoncorp2 header.b=sn0Rjnbl
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com
 (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com
 [35.155.198.111])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2A61D40CDE
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
 t=1797349234; x=1828885234;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=//PVvqMF1lId22VibP1mn/ucqmtwNF85cGhjfFOAXVw=;
 b=sn0RjnblWjTm3MEEMJ/phlLFlAw1lQbPq71vmAkiuwlUYgPiGunX1yE2
 yqXbrl/k1RfSJImOMf5MMUPp6eRnbdoO5u8Ry4dIE+QfZu2cA1kXRy9zK
 naIMkw8WWacV/8mUXY4SPaRbtbovgxh+wQFZ7KWw19X7QMMzswOd7cFdt
 3IDA3xvBKyfqZZzv+nBj6/+JPLLgP5Y1Mqw/PlbqcOE22yLZOfXcLINuD
 xOKhf5gYvQPhTIRWx4IHE/AMMuQEd8Krp9ETg/cp6YgsKJy0mrq+1I2t1
 nO+j8Huh+vHFdyNcbjXWyY1bh5c1KuKdzF5SWQkEkHACA95LmJHecHR9Z A==;
X-CSE-ConnectionGUID: UuGEm+b/Sxy6Pj20RkIAnw==
X-CSE-MsgGUID: abXhbhSZSheRaX9qTEVORw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794873600"; d="scan'208";a="36954679"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO
 smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
 by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:40:31 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:30218]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525]
 with esmtp (Farcaster)
 id 80791585-9b8c-4e4f-9872-278037bed84a; Tue, 15 Dec 2026 15:40:31 +0000 (UTC)
X-Farcaster-Flow-ID: 80791585-9b8c-4e4f-9872-278037bed84a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 15:40:31 +0000
Received: from dev-dsk-hagan-1f-c6b5e25f.us-east-1.amazon.com (172.19.159.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 15:40:29 +0000
From: "Craig I. Hagan" <hagan@amazon.com>
To: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <andrew+netdev@lunn.ch>, <linux-kernel@vger.kernel.org>, 
 <tactii@gmail.com>, <aleksandr.loktionov@intel.com>,
 <moriyax.kadosh@intel.com>, <vitaly.lifshits@intel.com>,
 <dima.ruinskiy@intel.com>, <hagan@amazon.com>
Subject: [PATCH iwl-net v2] e1000e: fix link stuck at 10 Mb/s after DMoff exit
Date: Tue, 15 Dec 2026 15:40:26 +0000
Message-ID: <20261215154026.18858-1-hagan@amazon.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an I219 (pch_spt+), a link outage of more than a few seconds (e.g. a
switch reboot) can bring the MAC back in DMoff, with the STATUS speed bits
reading 0. If DMoff has already ended by the time the watchdog runs, the
speed bits can still read 0. The watchdog decodes them as SPEED_10, and the
link stays at 10 Mb/s Full while the PHY is at 1000 Mb/s Full.
rx_crc_errors climb and jumbo traffic stalls until the interface is
manually reset. Seen on deployed machines and reproduced on an I219-LM
(8086:15b7).

The patch "e1000e: restore jumbo config after DMoff exit"
(https://lore.kernel.org/netdev/20260928210552.13266-1-hagan@amazon.com/)
handles DMoff that is still set when the watchdog runs. The watchdog
cannot detect the case above on its own, because STATUS then reads the
same as a real 10 Mb/s Full link.

Record DMoff (PCIM_STATE) in the link status interrupt, next to
mac.get_link_status, and have the watchdog's existing DMoff wait loop
start as if it had seen it, so it takes the same full-reset path.

This depends on that patch. Without it the loop ends in a bare PHY
reset, which clears the 10 Mb/s but not the jumbo configuration.

The unpatched driver stuck at 10 Mb/s on an I219-LM (8086:15b7) when
the switch port was shut for 90 s or the switch power cycled, behind a
Cisco C9200-48P and a TP-Link TL-SG108PE. Reproducing it needs no
kernel change. A debug build that logs STATUS was used to find the
cause, and the patch was tested on the same hardware and switches.

Fixes: def4ec6dce39 ("e1000e: PCIm function state support")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Craig I. Hagan <hagan@amazon.com>
---
Changes in v2:
- Clear mac.dmoff_at_lsc in the watchdog after acting on it, as suggested
  by Dima Ruinskiy, so the flag is consumed once and does not depend on a
  later LSC rewriting it.
- Rebased on the current dev-queue.
- v1: https://lore.kernel.org/netdev/20261119221548.10466-1-hagan@amazon.com/

Retested on 7.4.0-rc2 built from dev-queue with this patch (HZ=250, behind
the Cisco): 8 switch power cycles, 16 port-shut trials with a debug build
and 10 with the code as posted, all ending at 1000 Mb/s Full with 8972-byte
pings passing. The new path was taken 4 times. The v1 figures below were
not rerun.

Please keep this patch and "e1000e: restore jumbo config after DMoff
exit" (queued in net-queue dev-queue) together, in that order, when
they go to net and to stable. Without it, this patch ends in a bare PHY
reset: the link no longer sticks at 10 Mb/s, but the jumbo
configuration is still not restored.

This was seen on deployed machines running the stock Ubuntu 5.4.0-117
driver behind Cisco C9200-48P switches, on both IOS-XE 16.12.3a and
17.9.4a. After a switch reboot, ethtool reported 10 Mb/s Full while
mii-tool showed the PHY at 1000 Full, and rx_crc_errors kept climbing.
One machine stayed in that state for about a week.

On the bench, the unpatched driver on 5.4.0-117 (HZ=250) was logged
across 16 link-ups, each after the switch port had been shut for 90 s.
All 16 read 0x40080003 in the link status interrupt, and in 2 of them
DMoff had already ended by the time the watchdog ran:

  link status interrupt   0x40080003  DMoff, link up, FD, speed bits 0
  watchdog, +14.6 ms      0x00080003  DMoff over, speed bits still 0
  about 100 ms later      0x00080083  1000 Mb/s Full

With the unpatched driver, the link stuck at 10 Mb/s in 2 of 10 outages
behind the Cisco and in 2 of 20 behind a TP-Link TL-SG108PE V3, both on
5.4.0-117 at HZ=250. On 6.17.0-19 and 7.0.0-14 rebuilt with only
CONFIG_HZ changed to 250 (the Kconfig default), it stuck in 2 of 10
outages on each. At HZ=1000 it did not stick: in the logged runs the
watchdog always found DMoff still set, so the existing DMoff handling
ran. The difference comes from HZ, not the kernel version.

Behind the Cisco, every outage that stuck at 10 Mb/s also dropped jumbo
traffic: 8972-byte pings were lost while small pings passed. On
7.4.0-rc2 built from the same dev-queue tree without this patch (HZ=250,
Cisco on 17.9.4a), 2 of 10 outages instead ended at 1000 Mb/s with jumbo
traffic dropped until "ethtool -r". Neither of those two got a full
reset before link-up, and the full reset is what restores the jumbo
configuration ("e1000e: restore jumbo config after DMoff exit"). With
this patch, all 26 trials there got the full reset and passed jumbo
traffic.

With this patch, every reset and link cycle ended at 1000 Mb/s Full
with 8972-byte pings passing. Each cycle cut power to the switch for 5 s
to 4 min, or shut the port for 90 s. The port-shut cycles behind the
Cisco also ran under 200 Mb/s of jumbo traffic.
That covered 50 cycles on 5.4, 129 on 6.17, 404 on 7.0 and 29 on
7.4.0-rc2 (40 each on 6.17 and 7.0 and all 29 on 7.4.0-rc2 at HZ=250),
behind both switches. The new path was taken 21 times at HZ=250, 5 each
on 6.17 and 7.0 and 4 on 7.4.0-rc2, and never at HZ=1000.

 drivers/net/ethernet/intel/e1000e/hw.h     | 1 +
 drivers/net/ethernet/intel/e1000e/netdev.c | 7 +++++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/hw.h b/drivers/net/ethernet/intel/e1000e/hw.h
index 259b5fb8d..6f886090d 100644
--- a/drivers/net/ethernet/intel/e1000e/hw.h
+++ b/drivers/net/ethernet/intel/e1000e/hw.h
@@ -604,6 +604,7 @@ struct e1000_mac_info {
 	bool autoneg;
 	bool autoneg_failed;
 	bool get_link_status;
+	bool dmoff_at_lsc;
 	bool in_ifs_mode;
 	bool serdes_has_link;
 	bool tx_pkt_filtering;
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 64138bf4e..f1d0fb377 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -1800,6 +1800,7 @@ static irqreturn_t e1000_intr_msi(int __always_unused irq, void *data)
 	/* read ICR disables interrupts using IAM */
 	if (icr & E1000_ICR_LSC) {
 		hw->mac.get_link_status = true;
+		hw->mac.dmoff_at_lsc = er32(STATUS) & E1000_STATUS_PCIM_STATE;
 		/* ICH8 workaround-- Call gig speed drop workaround on cable
 		 * disconnect (LSC) before accessing any PHY registers
 		 */
@@ -1879,6 +1880,7 @@ static irqreturn_t e1000_intr(int __always_unused irq, void *data)
 
 	if (icr & E1000_ICR_LSC) {
 		hw->mac.get_link_status = true;
+		hw->mac.dmoff_at_lsc = er32(STATUS) & E1000_STATUS_PCIM_STATE;
 		/* ICH8 workaround-- Call gig speed drop workaround on cable
 		 * disconnect (LSC) before accessing any PHY registers
 		 */
@@ -5317,6 +5319,11 @@ static void e1000_watchdog_task(struct work_struct *work)
 			/* Checking if MAC is in DMoff state*/
 			if (er32(FWSM) & E1000_ICH_FWSM_FW_VALID) {
 				pcim_state = er32(STATUS);
+				/* DMoff may have ended since the LSC */
+				if (mac->dmoff_at_lsc) {
+					mac->dmoff_at_lsc = false;
+					pcim_state |= E1000_STATUS_PCIM_STATE;
+				}
 				while (pcim_state & E1000_STATUS_PCIM_STATE) {
 					if (tries++ == dmoff_exit_timeout) {
 						e_dbg("Error in exiting dmoff\n");

base-commit: 41ffdc2844dc074a47274435a23fed9393638387
-- 
2.47.3

