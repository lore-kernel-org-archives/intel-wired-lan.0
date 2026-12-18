Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1101606A685
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 13:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OI7WzKzQ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EmcDvgU0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E64281F53;
	Fri, 18 Dec 2026 13:42:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FR8JFdzMyikV; Fri, 18 Dec 2026 13:42:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A0BB981F81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797601329;
	b=fY1E2MEZLX9V9abkuzgf3W1+MBtrGKHXT/RKJK251HRZeO98N8fZ/Kmw7k4R2gBaEh8f
	 RPtRi9XPI7KyB30XUEP9Ee/xvEKo3rZ2JtJt+UvIzvlka+Mpf5yTg1eQpuN0Sj9hQp6d8
	 326T/zjw2E3hr1RjHdgsrlIrb2xQi7icajXADj9wjGsmRRyindEletRMmEBsw5N85p0DV
	 MN9ZcT7DBQPmzNpfiCVyTYxDbpaUb3yNr4693QjtXWvTTDRjAd7hlFfEOAsJUVwjU+Wgl
	 kzIbtynEFWknbQC4mk0Bv7TbJRd3dXdUSxgLpBFymfhJ3TFgmNGFNbptIKwiBY9WO4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BbgPYjKBTpiG/HexKF9zMcY3JMAG5MO9my/tECbVyys=;
	b=CXlbmaGDecI8g3bBkLMYcGEPFly860AFtnRnxPs2woD0hYFE+ATpSfvpg0hzjOnR0tYf
	 Zl69ybld3VmIke5eneebZWfqjF/zM/XxEcT6ojiXOC8eyH5TKU31C6G4IQGFOTuk97Zqj
	 oiyH/YPct6rQjzvBiaF2nR82F0Uv2fs0wgBL4p7iCzuzaMKyQ3Ir7RHVUDfXd9EN3qVXX
	 GkbSpYRH2EGAMxFyYb/P4lQ2aA8U+Jyy6U2YTOEUgE+KdUsryFI9Ba5JjnS17ofl9+Upk
	 W0ZQxVX6QvhC7kpixUr8Zp96VgeCIiqfRZ/JhJIKvGaGXWrTpeSHdv+T7k8eWCBbw7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797601329;
	bh=BbgPYjKBTpiG/HexKF9zMcY3JMAG5MO9my/tECbVyys=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OI7WzKzQTTB0iJogSIOKRKBfaAJ7S6kw5IUm6lFoDBMPAodfiZiKyowJHujtZB0O8
	 jm6+U25oIqCMdLn22DfL6yWqBdLw256Bsv8YyR7b1clR6ihIYtgSORqBZ11ZLFNc5t
	 pJg/nv1coK9NaPySXSN3pEFry5JJS0Am+4nK7NiYQRrwQH/ldxPRVmLMYxN9j2X7F7
	 wM9BseVUKtf2AlPzPi4IL14KUQ62kCHnJnIr7s+GQrqxyL7VKfs125VBECNfRWvt3/
	 aYL8k9qMqoZlxLFpr5KlF+xSxdgWNYfxXtfXZfbouLv1wAbg5636nYiFn/UDLdHsDu
	 pUYiAd8vPlIOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0BB981F81;
	Fri, 18 Dec 2026 13:42:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 22ECBD7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:42:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 149A8402F5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:42:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wrgHb7TuczGC for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 13:42:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 14A9240128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.16
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.16;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=EmcDvgU0
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 14A9240128
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797601329; x=1829137329;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=BbgPYjKBTpiG/HexKF9zMcY3JMAG5MO9my/tECbVyys=;
 b=EmcDvgU0YCUu2BSKCHSNEtlzegyzKPcu9dzKLYsP5CjKKKq6nrMVUtkb
 JXoowpirSI/R7BtsSoCm6v3czHHKB6ngzOECLyf6SMOqqy/VZkkwjICZr
 icnz2087aOHgyT9WLdHAhRiguxyb2mZzwAKWMhqTFCW0q+EddOxRLEav3
 IepmTWDqE5B8m40NP46yIIHawP5IPmvs686ncqXyhF6IiaqWdf0jxl5qu
 8hg4QXI0WVVOkv0ASSDx4zqQxcovlal246ZcFKVZrVTImHot59bbpUQ3Q
 4Mvxc4CfeiBhtliw+fGeGiKRJ3EN7O4fHXKIhro8K7bSq7mIMDG6tTeFP Q==;
X-CSE-ConnectionGUID: 4VA12fn7TLm9vokrZGPoDw==
X-CSE-MsgGUID: 5X1Zu+GBSTConWZz2gW9Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6786937"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6786937"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:42:07 -0800
X-CSE-ConnectionGUID: +aUU9xw1Tiqn5AzBfdKxIQ==
X-CSE-MsgGUID: x816aYqKTn+ZKp/yxfGeCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17923563"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993)
 ([10.211.93.152])
 by fmviesa008.fm.intel.com with ESMTP; 18 Dec 2026 05:42:00 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xeYDe-000000004cT-1EGu;
 Fri, 18 Dec 2026 13:41:58 +0000
Date: Fri, 18 Dec 2026 14:41:56 +0100
From: kernel test robot <lkp@intel.com>
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com,
 dave@stgolabs.net, jic23@kernel.org, dave.jiang@intel.com,
 alison.schofield@intel.com, vishal.l.verma@intel.com,
 karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org, yangxingui@huawei.com,
 James.Bottomley@hansenpartnership.com, mkp@kernel.org,
 jeff.hugo@oss.qualcomm.com
Cc: oe-kbuild-all@lists.linux.dev, iweiny@kernel.org, ming.li@zohomail.com,
 carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
 qat-linux@intel.com, dmaengine@vger.kernel.org,
 linux-media@vger.kernel.org, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org
Subject: Re: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration
 failure after reset
Message-ID: <20261218143620.oMf2NyBE-lkp@intel.com>
References: <20261217091617.24097-7-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-7-icheng@nvidia.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard,

kernel test robot noticed the following build warnings:

[auto build test WARNING on awilliam-vfio/next]
[also build test WARNING on pci/for-linus drm-misc/drm-misc-next linus/master awilliam-vfio/for-linus v7.4-rc7]
[cannot apply to linux-review/Richard-Cheng/PCI-MSI-Skip-MSI-MSI-X-restoration-when-config-space-is-inaccessible/20261116-145228 pci/next next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Richard-Cheng/PCI-Report-inaccessible-devices-during-state-restoration/20261217-171611
base:   https://github.com/awilliam/linux-vfio.git next
patch link:    https://lore.kernel.org/r/20261217091617.24097-7-icheng%40nvidia.com
patch subject: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration failure after reset
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261218/20261218143620.oMf2NyBE-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218143620.oMf2NyBE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218143620.oMf2NyBE-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/scsi/hisi_sas/hisi_sas_v3_hw.c:5164:6: warning: variable 'rc' is used uninitialized whenever 'if' condition is false [-Wsometimes-uninitialized]
    5164 |         if (!restore_status) {
         |             ^~~~~~~~~~~~~~~
   drivers/scsi/hisi_sas/hisi_sas_v3_hw.c:5168:6: note: uninitialized use occurs here
    5168 |         if (rc) {
         |             ^~
   drivers/scsi/hisi_sas/hisi_sas_v3_hw.c:5164:2: note: remove the 'if' if its condition is always true
    5164 |         if (!restore_status) {
         |         ^~~~~~~~~~~~~~~~~~~~
   drivers/scsi/hisi_sas/hisi_sas_v3_hw.c:5162:8: note: initialize the variable 'rc' to silence this warning
    5162 |         int rc;
         |               ^
         |                = 0
   1 warning generated.


vim +5164 drivers/scsi/hisi_sas/hisi_sas_v3_hw.c

  5155	
  5156	static void hisi_sas_reset_done_v3_hw(struct pci_dev *pdev, int restore_status)
  5157	{
  5158		struct sas_ha_struct *sha = pci_get_drvdata(pdev);
  5159		struct hisi_hba *hisi_hba = sha->lldd_ha;
  5160		struct Scsi_Host *shost = hisi_hba->shost;
  5161		struct device *dev = hisi_hba->dev;
  5162		int rc;
  5163	
> 5164		if (!restore_status) {
  5165			hisi_sas_init_mem(hisi_hba);
  5166			rc = hw_init_v3_hw(hisi_hba);
  5167		}
  5168		if (rc) {
  5169			dev_err(dev, "FLR: recovery failed rc=%d\n", rc);
  5170			clear_bit(HISI_SAS_REJECT_CMD_BIT, &hisi_hba->flags);
  5171			scsi_unblock_requests(shost);
  5172			clear_bit(HISI_SAS_RESETTING_BIT, &hisi_hba->flags);
  5173			up(&hisi_hba->sem);
  5174			return;
  5175		}
  5176	
  5177		hisi_sas_controller_reset_done(hisi_hba);
  5178		dev_info(dev, "FLR done\n");
  5179	}
  5180	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
