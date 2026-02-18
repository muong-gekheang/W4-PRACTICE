import 'package:flutter/material.dart';

import 'download_controler.dart';

class DownloadTile extends StatelessWidget {
  const DownloadTile({super.key, required this.controller});

  final DownloadController controller;

  // TODO

  IconData get downloadStatusIcon {
    switch(controller.status){
      case DownloadStatus.notDownloaded:
        return Icons.download;
      case DownloadStatus.downloading:
        return Icons.downloading;
      case DownloadStatus.downloaded:
        return Icons.folder;
    }
  }

  @override
  Widget build(BuildContext context) {


    return ListenableBuilder(
      listenable: controller,
      builder: (context, child) {
        final progressPercentage = controller.progress * 100;
        final downloadedSize =
            controller.ressource.size * progressPercentage / 100;
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.ressource.name,
                      style: TextStyle(color: Colors.black),
                    ),
                    Row(
                      children: [
                        Text(
                          '${progressPercentage} % completed - ${downloadedSize.toStringAsFixed(1)} of ${controller.ressource.size} MB',
                        ),
                      ],
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () {
                    if (controller.status == DownloadStatus.notDownloaded) {
                      controller.startDownload();
                    }
                  },
                  icon: Icon(downloadStatusIcon),
                ),
              ],
            ),
          ),
        );
      },
    );

    // TODO
  }
}
