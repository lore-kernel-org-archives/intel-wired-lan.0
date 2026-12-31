Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6554F606A683
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=imfyKCcx;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RyWOv1Xk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44D1C80887;
	Sat,  2 Jan 2027 14:11:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MTZB-7-m91qc; Sat,  2 Jan 2027 14:11:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 45CF2808C4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899109;
	b=aScz35K6Istd8vCq9I+4TOF32+XNJ5BV/PRoQ+Bs5m8MMhMFKrkPu5R1ZaHcoK7c6iA3
	 44pp56u5obPAobbdtTTKSJoFdNOmw4qxKKUlRiITksm9rzSmn7w1x6vHM3YX05QFXFKE6
	 1wXfEhf1/EK+/YjSDjezPl3OnuCLdWSX/G5dFHy1j9fPkgOMEnfe1E7AHT0lJIbW+1g55
	 wEnCRskHr2gWAELEGMl1pXQnHpN6jNQP0x/cOZCPLnmB0RXRHX317ilJXbkGGgAPO0zar
	 GZMnwSkfWyPrm6tKITiGAFS7sLub3DbW7GF+LOwMBWrkwmB+Qh4I7z6Rzodhg+ZoPnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899109;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=To/0/gqOKEbRQn/gBjtLb1tAubvFVeQkU4ueTwsZi5k=;
	b=L0K/SSMQa2t5HAH84/3dkZ7CLOqrkHT8fY4FBzjdMDKNHtPW/CzzPH0HpTjEvB9VgrnB
	 QjE0QKIwMvxSpKPiiFX94Qdqq01gfjs9AWc+UjOQ3XcMThVrlgO0TJ+w9w3fyByVJyqn2
	 TIJe+Sez11byC4gS6ah3BSwyndfjAZhV6Cnitoy/SCYuT2fbH6SKaBJyUKrO1gz++6m+R
	 G0ljAmLA3oaJ4rrOb/PrUbfYCDEQyT3t9lBXDKeNSnN0SbqXqXQwJaR2KHOTWOCoxKK4r
	 IJWkzXE4fSo33vJjK9mLosbz1ul/qNaxb1hh86tnzOhpaWgDcZCjuoAfbuEXA5RtcxA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899109;
	bh=To/0/gqOKEbRQn/gBjtLb1tAubvFVeQkU4ueTwsZi5k=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=imfyKCcxYtln7R53k1qmgHQotZe/p26xawkQVnUJXZ2xkje1XY+8KHhCgZ07+fhk3
	 6JT4oRy6D8i/0ZowQ4TSr4kGRe1Pdoekkqvc7cJ/bmSONFMJs+7FzRc4FjTgftLlgs
	 3sjAl/h5HQOheWWHobwegG6GP+x1CBfOqnpWSuYPHAkNNGRYl1Ufm6cwjYbwNKjLYD
	 kS/BrdeKGP/9pAwzaCITAVNPL/OqMEnmCi4OJGs/VFxEj0XQVvpt3qYDAQfbNvCDPN
	 EPNgMbq5L6CEp78kExLrL4Qu8hySLuWonaZTHi51qfjqA6TK7Fa/Ch0H1xCdqIdX4l
	 AHRCpiOiN/0xg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 45CF2808C4;
	Sat,  2 Jan 2027 14:11:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C7F783F3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:33:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C5B73606EC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:33:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AiDlQIlpffdt for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 09:33:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C067760668
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=117.135.210.3
X-Greylist: delayed 394 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 31 Dec 2026 09:33:45 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=RyWOv1Xk
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=117.135.210.3;
 helo=m16.mail.163.com; envelope-from=shxzhaosr@163.com; receiver=<UNKNOWN> 
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C067760668
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=To/0/gqOKEbRQn/gBjtLb1tAubvFVeQkU4ueTwsZi5k=;
 b=RyWOv1XkgJM/o5atkvMBbf5khQXnjFD0dD0MAyaAhpWw5WKVSoLPAxKroqpObK
 WIfIY2RuFVSwOgus2B/1ENxiftNUdwPxwvvTiT9z35+JYsBaAoEP+oh17v1sUoAx
 mAUVqpYdp2XkHEUNbVNqQV+MkziObmM/TlMn4+NIKLMEE=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD3HxXXHzZrdXhVSg--.29274S2; 
 Thu, 31 Dec 2026 17:26:48 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <jacob.e.keller@intel.com>
Cc: <aleksander.lobakin@intel.com>, <maciej.fijalkowski@intel.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
Subject: [PATCH net] i40e: validate DDP profile layout and section bounds
Date: Thu, 31 Dec 2026 17:26:47 +0800
Message-ID: <179870920765.26450.771106125160111900@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3HxXXHzZrdXhVSg--.29274S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3urWrAr1UCryrCF45tw43Jrb_yoWDAryfpF
 y5WFyUKrn7trn7G34UXF48uF4rK39xJry3W3sxWF95t3sIqF4vga1UKFWFyFn8urWkAw1a
 yw1DuFWrAr4kZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j8vtAUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hhmpGs2H9iH0QAA34
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i40e DDP loading trusts profile metadata from the firmware file:
device_table_count, the NVM count, section_count, and section offsets are
used to calculate pointers without checking that they fit within the
profile buffer.  i40e_ddp_is_pkg_hdr_valid() also accepts segment offsets
whose generic segment header extends past the end of the package, and its
size calculation can overflow 32 bits.

Pass the remaining profile buffer size into profile validation and verify
the device table, NVM table, section table, section headers, AQ datalen,
and MMIO section sizes before dereferencing them.  Validate the metadata
and profile segment headers and keep the top-level segment size arithmetic
in size_t.  Check the package minimum size before reading the version
field.

Fixes: cdc594e00370 ("i40e: Implement DDP support in i40e driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
--- a/drivers/net/ethernet/intel/i40e/i40e_common.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_common.c
@@ -4895,27 +4895,43 @@
  * @profile: pointer to the profile segment of the package to be validated
  * @track_id: package tracking id
  * @rollback: flag if the profile is for rollback.
+ * @profile_size: remaining size of the buffer starting at @profile.
  *
- * Validates supported devices and profile's sections.
+ * Validates supported devices, profile layout, and profile sections.
  */
 static int
 i40e_validate_profile(struct i40e_hw *hw, struct i40e_profile_segment *profile,
-		      u32 track_id, bool rollback)
+		      u32 track_id, bool rollback, size_t profile_size)
 {
 	struct i40e_profile_section_header *sec = NULL;
+	struct i40e_profile_aq_section *aq;
 	struct i40e_section_table *sec_tbl;
 	u32 vendor_dev_id;
 	int status = 0;
-	u32 dev_cnt;
+	u32 dev_cnt, nvm_cnt, sec_cnt;
 	u32 sec_off;
 	u32 i;
+	size_t table_off, sec_tbl_off, sec_arr_off;
 
 	if (track_id == I40E_DDP_TRACKID_INVALID) {
 		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid track_id\n");
 		return -EOPNOTSUPP;
 	}
 
+	if (profile_size < sizeof(*profile)) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid profile size\n");
+		return -EINVAL;
+	}
+
 	dev_cnt = profile->device_table_count;
+	table_off = sizeof(*profile);
+	if (dev_cnt > (profile_size - table_off) /
+			sizeof(profile->device_table[0])) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE,
+			   "Invalid device table count\n");
+		return -EINVAL;
+	}
+
 	for (i = 0; i < dev_cnt; i++) {
 		vendor_dev_id = profile->device_table[i].vendor_dev_id;
 		if ((vendor_dev_id >> 16) == PCI_VENDOR_ID_INTEL &&
@@ -4928,12 +4944,42 @@
 		return -ENODEV;
 	}
 
-	I40E_SECTION_TABLE(profile, sec_tbl);
+	table_off += (size_t)dev_cnt * sizeof(profile->device_table[0]);
+	if (profile_size - table_off < sizeof(nvm_cnt)) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid NVM table\n");
+		return -EINVAL;
+	}
+	nvm_cnt = *(u32 *)((u8 *)profile + table_off);
+	if ((size_t)nvm_cnt + 1 >
+		(profile_size - table_off) / sizeof(u32)) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid NVM table count\n");
+		return -EINVAL;
+	}
+	sec_tbl_off = table_off + ((size_t)nvm_cnt + 1) * sizeof(u32);
+	if (profile_size - sec_tbl_off < sizeof(u32)) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid section table\n");
+		return -EINVAL;
+	}
+	sec_tbl = (struct i40e_section_table *)((u8 *)profile + sec_tbl_off);
+	sec_cnt = sec_tbl->section_count;
+	sec_arr_off = sec_tbl_off + sizeof(u32);
+	if (sec_cnt > (profile_size - sec_arr_off) / sizeof(u32)) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE,
+			   "Invalid section count\n");
+		return -EINVAL;
+	}
 
-	/* Validate sections types */
-	for (i = 0; i < sec_tbl->section_count; i++) {
-		sec_off = sec_tbl->section_offset[i];
-		sec = I40E_SECTION_HEADER(profile, sec_off);
+	/* Validate section types and boundaries */
+	for (i = 0; i < sec_cnt; i++) {
+		sec_off = ((u32 *)((u8 *)profile + sec_arr_off))[i];
+		if (sec_off > profile_size ||
+		    profile_size - sec_off < sizeof(*sec)) {
+			i40e_debug(hw, I40E_DEBUG_PACKAGE,
+				   "Invalid section offset\n");
+			return -EINVAL;
+		}
+		sec = (struct i40e_profile_section_header *)
+			((u8 *)profile + sec_off);
 		if (rollback) {
 			if (sec->section.type == SECTION_TYPE_MMIO ||
 			    sec->section.type == SECTION_TYPE_AQ ||
@@ -4950,6 +4996,32 @@
 				return -EOPNOTSUPP;
 			}
 		}
+
+		if (sec->section.type == SECTION_TYPE_AQ) {
+			if (profile_size - sec_off - sizeof(*sec) < sizeof(*aq)) {
+				i40e_debug(hw, I40E_DEBUG_PACKAGE,
+					   "Invalid AQ section\n");
+				return -EINVAL;
+			}
+			aq = (struct i40e_profile_aq_section *)&sec[1];
+			if (aq->datalen >
+				profile_size - sec_off - sizeof(*sec) - sizeof(*aq)) {
+				i40e_debug(hw, I40E_DEBUG_PACKAGE,
+					   "Invalid AQ section data\n");
+				return -EINVAL;
+			}
+		}
+
+		if (sec->section.type == SECTION_TYPE_MMIO ||
+		    sec->section.type == SECTION_TYPE_RB_MMIO) {
+			if (sec->section.size >
+				profile_size - sec_off - sizeof(*sec) ||
+				sec->section.size > 0xFFFFU - sizeof(*sec)) {
+				i40e_debug(hw, I40E_DEBUG_PACKAGE,
+					   "Invalid MMIO section size\n");
+				return -EINVAL;
+			}
+		}
 	}
 
 	return status;
@@ -4960,12 +5032,13 @@
  * @hw: pointer to the hardware structure
  * @profile: pointer to the profile segment of the package to be downloaded
  * @track_id: package tracking id
+ * @profile_size: remaining size of the buffer starting at @profile.
  *
  * Handles the download of a complete package.
  */
 int
 i40e_write_profile(struct i40e_hw *hw, struct i40e_profile_segment *profile,
-		   u32 track_id)
+		   u32 track_id, size_t profile_size)
 {
 	struct i40e_profile_section_header *sec = NULL;
 	struct i40e_profile_aq_section *ddp_aq;
@@ -4976,7 +5049,8 @@
 	u32 sec_off;
 	u32 i;
 
-	status = i40e_validate_profile(hw, profile, track_id, false);
+	status = i40e_validate_profile(hw, profile, track_id, false,
+				       profile_size);
 	if (status)
 		return status;
 
@@ -5023,12 +5097,13 @@
  * @hw: pointer to the hardware structure
  * @profile: pointer to the profile segment of the package to be removed
  * @track_id: package tracking id
+ * @profile_size: remaining size of the buffer starting at @profile.
  *
  * Rolls back previously loaded package.
  */
 int
 i40e_rollback_profile(struct i40e_hw *hw, struct i40e_profile_segment *profile,
-		      u32 track_id)
+		      u32 track_id, size_t profile_size)
 {
 	struct i40e_profile_section_header *sec = NULL;
 	struct i40e_section_table *sec_tbl;
@@ -5038,7 +5113,8 @@
 	u32 sec_off;
 	int i;
 
-	status = i40e_validate_profile(hw, profile, track_id, true);
+	status = i40e_validate_profile(hw, profile, track_id, true,
+				       profile_size);
 	if (status)
 		return status;
 
--- a/drivers/net/ethernet/intel/i40e/i40e_ddp.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ddp.c
@@ -221,19 +221,12 @@
 				      size_t size_huge)
 {
 	u32 size = 0xFFFFFFFFU & size_huge;
-	u32 pkg_hdr_size;
+	size_t pkg_hdr_size;
 	u32 segment;
 
 	if (!pkg_hdr)
 		return false;
 
-	if (pkg_hdr->version.major > 0) {
-		struct i40e_ddp_version ver = pkg_hdr->version;
-
-		netdev_err(netdev, "Unsupported DDP profile version %u.%u.%u.%u",
-			   ver.major, ver.minor, ver.update, ver.draft);
-		return false;
-	}
 	if (size_huge > size) {
 		netdev_err(netdev, "Invalid DDP profile - size is bigger than 4G");
 		return false;
@@ -243,8 +236,15 @@
 		netdev_err(netdev, "Invalid DDP profile - size is too small.");
 		return false;
 	}
+	if (pkg_hdr->version.major > 0) {
+		struct i40e_ddp_version ver = pkg_hdr->version;
+
+		netdev_err(netdev, "Unsupported DDP profile version %u.%u.%u.%u",
+			   ver.major, ver.minor, ver.update, ver.draft);
+		return false;
+	}
 
-	pkg_hdr_size = sizeof(u32) * (pkg_hdr->segment_count + 2U);
+	pkg_hdr_size = sizeof(u32) * ((size_t)pkg_hdr->segment_count + 2U);
 	if (size < pkg_hdr_size) {
 		netdev_err(netdev, "Invalid DDP profile - too many segments");
 		return false;
@@ -258,7 +258,8 @@
 				   segment);
 			return false;
 		}
-		if (pkg_hdr_size > offset || offset >= size) {
+		if (pkg_hdr_size > offset || offset > size ||
+		    size - offset < sizeof(struct i40e_generic_seg_header)) {
 			netdev_err(netdev,
 				   "Invalid DDP profile %u segment offset",
 				   segment);
@@ -292,6 +293,7 @@
 	struct i40e_vsi *vsi = np->vsi;
 	struct i40e_pf *pf = vsi->back;
 	u32 track_id;
+	size_t metadata_off, profile_off;
 	int istatus;
 	int status;
 
@@ -313,6 +315,13 @@
 		return -EINVAL;
 	}
 
+	metadata_off = (const u8 *)metadata_hdr - data;
+	if (metadata_off > size ||
+	    size - metadata_off < sizeof(*metadata_hdr)) {
+		netdev_err(netdev, "Invalid metadata segment in DDP recipe.");
+		return -EINVAL;
+	}
+
 	track_id = metadata_hdr->track_id;
 	profile_hdr = (struct i40e_profile_segment *)
 		i40e_find_segment_in_package(SEGMENT_TYPE_I40E, pkg_hdr);
@@ -321,6 +330,13 @@
 		return -EINVAL;
 	}
 
+	profile_off = (const u8 *)profile_hdr - data;
+	if (profile_off > size ||
+	    size - profile_off < sizeof(*profile_hdr)) {
+		netdev_err(netdev, "Invalid profile segment in DDP recipe.");
+		return -EINVAL;
+	}
+
 	pinfo.track_id = track_id;
 	pinfo.version = profile_hdr->version;
 	if (is_add)
@@ -360,7 +376,8 @@
 
 	/* Load profile data */
 	if (is_add) {
-		status = i40e_write_profile(&pf->hw, profile_hdr, track_id);
+		status = i40e_write_profile(&pf->hw, profile_hdr, track_id,
+					    size - profile_off);
 		if (status) {
 			if (status == -ENODEV) {
 				netdev_err(netdev,
@@ -371,7 +388,8 @@
 			return -EIO;
 		}
 	} else {
-		status = i40e_rollback_profile(&pf->hw, profile_hdr, track_id);
+		status = i40e_rollback_profile(&pf->hw, profile_hdr, track_id,
+					       size - profile_off);
 		if (status) {
 			netdev_err(netdev, "Failed to remove DDP profile.");
 			return -EIO;
--- a/drivers/net/ethernet/intel/i40e/i40e_prototype.h
+++ b/drivers/net/ethernet/intel/i40e/i40e_prototype.h
@@ -448,10 +448,10 @@
 			     struct i40e_package_header *pkg_header);
 int
 i40e_write_profile(struct i40e_hw *hw, struct i40e_profile_segment *i40e_seg,
-		   u32 track_id);
+		   u32 track_id, size_t profile_size);
 int
 i40e_rollback_profile(struct i40e_hw *hw, struct i40e_profile_segment *i40e_seg,
-		      u32 track_id);
+		      u32 track_id, size_t profile_size);
 /* i40e_ddp */
 int i40e_ddp_flash(struct net_device *netdev, struct ethtool_flash *flash);

