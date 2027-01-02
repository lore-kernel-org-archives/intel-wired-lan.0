Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65DB606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=q0beGJaq;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=m0AED9HB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C635080B08;
	Sat,  2 Jan 2027 14:12:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y9txZR9DsvFR; Sat,  2 Jan 2027 14:12:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E09D280AD3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899130;
	b=mQS++Ar0VxAZ6Sz2i6saHEQDOwKz5s0WZRQT9X3UBQrg8kbEo/EWwOeKnQC1CTi2b29Y
	 ieX7TP3iNIgQ/bAe5EVYyIFuDNJy5mDWNJyjYwGnJ4Cg2gdehRlumZMlxOouLJWwy53G2
	 MM0nL8+f7Amva0qNU2+p22AA7c/5AKoc4otXEUOa8kNjf8GCkKdq7ZEhYaMfMx8g2zTC1
	 SvHK6zL8NZc/aInnytLbG2oQtXaHcWUJ4WOYdC1qHdOfthh93GCiXKvqrbLWuGRfcPg5J
	 3p1dOm3KOXfa1wbhfOOi5Dhm508qUca6lQc30kPkIJrAEJ2F0mOtWXBOQoBVySSouFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899130;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=peF9HTRXilBuJvFbYMRXUTdhqpCzWA8ffjoQTZ1UoNo=;
	b=MIBV23lpWXlJSFpID7RE9kdXvlePpaqGH/CC9alfq2wrcNRnq09t9AsNPMYdTzd5k0so
	 8JSPgXEm8Ew3WDniZOnmfg62WsCEZML/0P/brCov6XXYSNXLz0SPG597qI0NRFQReAv6+
	 w1yikJak4yifmIUvMP8rXTd01yW6Wl6P3cSECMdCieL2d9TmE1Ayis06YHvXQrGVqf9Lq
	 lfc1uu/cBVPk1IZaPIagK0hzGfuC1zqSymcAbXHxLUro6oTBQr9RGa7d+2gymRn8vQYus
	 GYfQbGlJ/7THDbw4NLSpC2HSCtfoYr9JCWaB3uQHhOfvJCgmEXdjVRawk4cHqBsFbqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899129;
	bh=peF9HTRXilBuJvFbYMRXUTdhqpCzWA8ffjoQTZ1UoNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q0beGJaqhZl46jDqfI/IYkS9vGCHJU+gRd2LFQyGZkjbUnHJSagJAJM38I+ywBxWZ
	 l1d/QlaT2koOB3hRrZidbqJvIg/8hQljZ2gWehoLIdBjuAEtloX62BbdEdaUPCrshh
	 iNCzglyQ7Io5yFRKGGEtrZ5NOMlYgmb1pZOahzpXkYOLJpZ+TML9IVrTv7+tnFAfhh
	 M0IRoOD4vwCqlyDoTImj0lygxcIdFD7iHkZx5BIqydKkbg7upEAt+ygLXMYAcShEM0
	 kNIRq/twXjyuMO2YVzO53eysetcUWF0nw0+lq4n4lSXyMvfIAFYK014Oez4xB+zw34
	 hZVadH8KeGWBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E09D280AD3;
	Sat,  2 Jan 2027 14:12:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B8B5E3D9
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:19:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B60AB4057D
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:19:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fX3Glrk-ecMG for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 12:19:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B9BE24056A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=117.135.210.3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=117.135.210.3;
 helo=m16.mail.163.com; envelope-from=shxzhaosr@163.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=m0AED9HB
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B9BE24056A
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=peF9HTRXilBuJvFbYMRXUTdhqpCzWA8ffjoQTZ1UoNo=;
 b=m0AED9HBXgVR5R4Vgp/rAV/ZCvsQOsbRfhylqZaqduwUlUcaXsR5zGfPmWQpwj
 G3u9+WlQHRJ3kT/uuXUnnTWeZHoGcQvIVdkrXCLYNF8RzyHZLYnlftVI8xwOOfma
 KzFguH27eXyo8h8V0ZFodqaeyBIIBRsbyY44HcjmS5vDw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id
 _____wDnL1OI6jhrLFP9Sg--.21376S2; 
 Sat, 02 Jan 2027 20:16:10 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <jacob.e.keller@intel.com>
Cc: <aleksander.lobakin@intel.com>, <maciej.fijalkowski@intel.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
Subject: [PATCH net v2] i40e: validate DDP profile layout and section bounds
Date: Sat, 02 Jan 2027 20:16:07 +0800
Message-ID: <179889216755.16.4099989161284151507@163.com>
In-Reply-To: <179870920765.26450.771106125160111900@163.com>
References: <179870920765.26450.771106125160111900@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnL1OI6jhrLFP9Sg--.21376S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3urWrAr1UAw4kurykXF1kXwb_yoWDuryxpF
 y5WFyUKr1ktrnrG34UXF48uF4rK39xJFy3W3sxWasYywnIqF4vga1UKFWFyFn8urWkAw1a
 yw1DuFWrArWkZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jFv38UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7grFBGs46orZtgAA35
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,UNPARSEABLE_RELAY
	autolearn=unavailable autolearn_force=no version=4.0.1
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
safe on 32-bit size_t builds as well.  Check the package minimum size
before reading the version field.

Fixes: cdc594e00370 ("i40e: Implement DDP support in i40e driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
- Bound segment_count before size arithmetic to avoid 32-bit size_t overflow.
- Use nvm_cnt >= ... instead of nvm_cnt + 1 to avoid 32-bit wraparound.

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
+	if ((size_t)nvm_cnt >=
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
@@ -243,8 +236,21 @@
 		netdev_err(netdev, "Invalid DDP profile - size is too small.");
 		return false;
 	}
+	if (pkg_hdr->version.major > 0) {
+		struct i40e_ddp_version ver = pkg_hdr->version;
 
-	pkg_hdr_size = sizeof(u32) * (pkg_hdr->segment_count + 2U);
+		netdev_err(netdev, "Unsupported DDP profile version %u.%u.%u.%u",
+			   ver.major, ver.minor, ver.update, ver.draft);
+		return false;
+	}
+
+	if (pkg_hdr->segment_count >
+	    (size - sizeof(*pkg_hdr)) / sizeof(u32)) {
+		netdev_err(netdev, "Invalid DDP profile - too many segments");
+		return false;
+	}
+	pkg_hdr_size = sizeof(*pkg_hdr) +
+		       (size_t)pkg_hdr->segment_count * sizeof(u32);
 	if (size < pkg_hdr_size) {
 		netdev_err(netdev, "Invalid DDP profile - too many segments");
 		return false;
@@ -258,7 +264,8 @@
 				   segment);
 			return false;
 		}
-		if (pkg_hdr_size > offset || offset >= size) {
+		if (pkg_hdr_size > offset || offset > size ||
+		    size - offset < sizeof(struct i40e_generic_seg_header)) {
 			netdev_err(netdev,
 				   "Invalid DDP profile %u segment offset",
 				   segment);
@@ -292,6 +299,7 @@
 	struct i40e_vsi *vsi = np->vsi;
 	struct i40e_pf *pf = vsi->back;
 	u32 track_id;
+	size_t metadata_off, profile_off;
 	int istatus;
 	int status;
 
@@ -313,6 +321,13 @@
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
@@ -321,6 +336,13 @@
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
@@ -360,7 +382,8 @@
 
 	/* Load profile data */
 	if (is_add) {
-		status = i40e_write_profile(&pf->hw, profile_hdr, track_id);
+		status = i40e_write_profile(&pf->hw, profile_hdr, track_id,
+					    size - profile_off);
 		if (status) {
 			if (status == -ENODEV) {
 				netdev_err(netdev,
@@ -371,7 +394,8 @@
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

